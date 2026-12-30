import AppKit
import DownwriteCore

/// Editing right after another app rewrote the file, end to end (DW-021): the real app and SwiftUI's own `NSDocument`, reloaded by the
/// editor's file watcher. The first edit after a reload must mark the document as edited, and undo must work on the edits made since the
/// reload and never reach back past it. Keys go through the app's event queue, as a person's do: AppKit closes an undo group, which is
/// what marks the document, at the end of an event, so a key handed straight to the window from a task can stay unmarked, reload or not.
extension SelfTest {
    /// `--selftest-reload-only`: run only this step (for development).
    static var reloadOnly: Bool { CommandLine.arguments.contains("--selftest-reload-only") }

    /// Runs in the run's first editor window and puts the file back as it found it.
    static func reloadWalkthrough(reusing tv: EditorTextView) async {
        func fail(_ what: String, _ detail: String = "") { check(false, "reload: " + what, detail: detail) }
        guard let window = tv.window, let url = window.representedURL, let document = NSDocumentController.shared.document(for: url),
              let undo = tv.undoManager else { return fail("the editor window is available") }
        let kept = tv.string
        window.makeKeyAndOrderFront(nil)
        window.makeFirstResponder(tv)

        /// Rewrites the file behind the app's back and waits for the watcher to show it.
        func rewrite(_ text: String) async -> Bool {
            guard await waitUntil(timeout: 10, { !document.isDocumentEdited }) else { return false }
            do { try text.write(to: url, atomically: true, encoding: .utf8) } catch { return false }
            return await waitUntil(timeout: 15) { tv.string == text }
        }
        func typeX() async {
            guard let e = NSEvent.keyEvent(with: .keyDown, location: .zero, modifierFlags: [], timestamp: ProcessInfo.processInfo.systemUptime,
                                           windowNumber: window.windowNumber, context: nil, characters: "x", charactersIgnoringModifiers: "x",
                                           isARepeat: false, keyCode: 7) else { return }
            let length = tv.string.utf16.count
            NSApp.postEvent(e, atStart: false)
            _ = await waitUntil(timeout: 5) { tv.string.utf16.count != length }
        }
        func settle() async { try? await Task.sleep(nanoseconds: 300_000_000) }

        // The second round reloads over an undo history (the first round's edit), the third over a saved edit and a different length.
        let rounds = ["# One\n\nRewritten by another app.\n", "# Two\n\nRewritten again, over an undo history.\n", "Three.\n"]
        for (i, text) in rounds.enumerated() {
            let round = "round \(i + 1)"
            guard await rewrite(text) else {
                fail("\(round): the window shows the rewritten file", "edited \(document.isDocumentEdited), \(tv.string.count) characters")
                break
            }
            await settle()
            check(!document.isDocumentEdited, "reload: \(round): the reload itself is not an edit")
            undo.undo()
            await settle()
            check(tv.string == text, "reload: \(round): undo before any new edit leaves the reloaded text alone", detail: tv.string)

            tv.setSelectedRange(NSRange(location: text.utf16.count, length: 0))
            await typeX()
            check(tv.string == text + "x", "reload: \(round): a key is typed", detail: tv.string)
            let marked = await waitUntil(timeout: 5) { document.isDocumentEdited }
            check(marked, "reload: \(round): the first edit after the reload marks the document as edited", detail: "undo grouping level \(undo.groupingLevel)")

            undo.undo()
            await settle()
            check(tv.string == text, "reload: \(round): that edit can be undone", detail: tv.string)
            undo.redo()
            await settle()
            check(tv.string == text + "x", "reload: \(round): and redone", detail: tv.string)

            document.save(nil)
            let saved = await waitUntil(timeout: 8) { (try? String(contentsOf: url, encoding: .utf8)) == text + "x" && !document.isDocumentEdited }
            check(saved, "reload: \(round): the edit is saved and the mark goes away", detail: "edited \(document.isDocumentEdited)")
        }
        let back = await rewrite(kept)
        check(back, "reload: the file is put back")
    }
}
