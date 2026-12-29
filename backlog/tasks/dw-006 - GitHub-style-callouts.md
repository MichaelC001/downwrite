---
id: DW-006
title: 'GitHub-style callouts'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-006--github-style-callouts'
  - 'docs/changes/2026-10-12-github-style-callouts/'
  - 'change/2026-10-12-github-style-callouts'
  - 'https://github.com/derrickwheals/downwrite/pull/21'
  - 'https://app.todoist.com/app/task/6hjfjH4QfpgpMcRq'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Render `> [!NOTE]`, `> [!TIP]`, `> [!WARNING]` etc. as coloured callouts with a bar and label, marker line hidden like other syntax. Currently shown as a plain quote with the literal `[!NOTE]` text.

**Watch:** low cost for the value, and it could reasonably move up the list. Decide which types to support, whether to accept other editors' variants such as foldable `[!note]+`, and how callouts interact with folding. Works in the same files as DW-003/DW-007, so avoid running those in parallel.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:13Z

---

*Migrated from Todoist — posted 2026-10-12 by the agent*

**Intent drafted for DW-006** (status: draft, not yet accepted). Source: `docs/changes/2026-10-12-github-style-callouts/intent.md` in the downwrite repo. Track: feature. Raised 2026-10-12.

**Problem**

`> [!NOTE]`, `> [!TIP]`, `> [!WARNING]` and similar render as coloured callouts on GitHub and in several editors, and documentation written for GitHub uses them heavily. In Downwrite they show as a plain quote with the literal `[!NOTE]` text, so the author sees something different from the reader. A search of `Sources/` and `Tests/` on 2026-10-12 finds no callout handling: a block quote is a `.quote` span with a `quoteDepth` per line, drawn with a bar, and nothing looks at the first line's content. The same gap exists in print, PDF and HTML export, which emit a plain `<blockquote>`, so the exported page shows the literal `[!NOTE]` too.

**Proposed outcome**

- A block quote whose first line is a callout marker of a supported type (for example `> [!NOTE]`) is shown as a callout: a coloured bar and a label naming the type ("Note"), with the marker text itself hidden while the caret is away from it, like other Markdown syntax. The rest of the quote is the callout's body, and paragraphs, inline formatting, lists and code inside it behave as they do inside a quote today.
- Each supported type is visibly distinct, and the type is readable from the label as well as the colour, so it does not depend on colour alone.
- While the caret is on the marker line the literal `[!NOTE]` shows so it can be edited, and when the caret leaves it the callout comes back. Typing a marker onto an existing quote turns it into a callout, and deleting it turns it back into a plain quote.
- A quote that is not a recognised callout (an unknown type, a marker that is not on the first line) is unchanged: same bar, same indent, same marker hiding.
- The file on disk is untouched and stays valid Markdown. Anywhere else (GitHub aside) it degrades to an ordinary quote.
- Print, PDF and HTML export show the callout as a callout instead of the literal marker text, in the fixed light page, from the document text alone.
- The Markdown source view (⌘/) shows the plain text as it does for everything else.
- A VoiceOver user can tell what kind of callout they are in.
- Not in this change: user-defined callout types, a settings pane for callouts, syntax highlighting (DW-003), focus mode (DW-007), and the wider accessibility audit (DW-011).

**Affected users and systems**

Anyone who writes READMEs, documentation or notes meant to be read on GitHub, or who opens such files from a repository, which is most Markdown users. Involved (to be confirmed in the spec and plan):

- `DownwriteCore`: `MarkdownAnalyzer.blockQuote` and `quoteMarkers`, `Analysis.swift` (a record per callout and its type, like `CodeBlockInfo`), and Linux-runnable tests.
- `Palette`, `ThemeCatalog`, `VSCodeTheme.convert`: callout colours in every built-in and imported theme, within the legibility floors of `ThemeCatalogTests` and `VSCodeThemeTests`.
- `Sources/Downwrite`: `MarkdownStyler` (quote branch), `DWLayoutManager` (quote bar and label), `EditorCoordinator` (reveal of the marker line).
- `DocumentRenderer`, `HTMLSanitizer`, `PrintStyle` (export emits `<blockquote>` today).
- Folding (`foldRegions`, `FoldState`): a callout inside a folded heading or list item hides and reveals with it.
- `README.md` and `FEATURE-LIST.md` once it ships.

**Constraints**

- Markdown and block-boundary decisions live in `DownwriteCore` and are unit-tested on Linux; the app target only draws and handles reveal.
- Offsets are UTF-16. Hiding is the 0.1 pt clear font on marker characters, never deleting text; the reveal rule is inclusive of both boundaries.
- No new dependencies.
- Colours come from the `Palette` and must read in every built-in and imported theme, light and dark, without breaking the existing legibility tests (including the 300 random imported themes).
- Moving the caret across a callout must not restyle more than the lines whose look changed.
- Existing quote behaviour is unchanged for anything that is not a callout.
- The editor's other behaviour is unchanged: folding, source view, table and diagram overlays, contents sidebar, code-block copy control, external-change reload.
- Export output may depend only on the text, the document's name and folder, and the files and diagrams the text refers to; never the theme, settings, folds or source view. Sanitiser adversarial tests stay green.
- Sequencing: do not run in parallel with DW-003 or DW-007; can run beside DW-002 and DW-010.

**Open questions**

1. Which types? GitHub defines five (Note, Tip, Important, Warning, Caution); Obsidian and others accept many more. What happens to a type outside the set?
2. Which syntax variants? Lower-case types (`[!note]`), a custom title after the marker, foldable `[!note]+` / `[!note]-`. Foldable implies a collapse control and state that is not in the file.
3. What counts as a callout? Marker on the first line only; text after it on that line; nesting inside a quote or list item; an empty callout.
4. How does it look? Background tint, icon, how the label gets its room, and whether themes get new `Palette` fields or the colours are derived (which decides imported VS Code themes).
5. What reveals the marker: the caret on the marker line, or anywhere in the callout?
6. How do callouts interact with folding? Simplest: not a fold region of their own.
7. Is export in this change, or a follow-up?
8. The uncommitted bug that fences inside a quote never hide (`docs/backlog-items/BUG-fence-in-quote-or-list-marker-line-not-hidden.md`): fix first, alongside, or leave?

**Decision:** not yet decided. Awaiting accept, reject or revise.

---

author: Derrick Wheals
created: 2026-11-28T01:28:52Z

---

*Migrated from Todoist — posted 2026-10-12 by the agent*

**Spec drafted for DW-006 (part 1 of 2)** (status: draft, not yet approved). Source: `docs/changes/2026-10-12-github-style-callouts/spec.md` in the downwrite repo. Track: feature. Intent accepted 2026-10-12. Part 2 has the design, flags and verification.

**Summary**

A top-level block quote that starts with a marker line such as `> [!NOTE]` is shown as a callout: a bar in the type's colour, and on the marker line a small icon, the type name ("Note") and, if the author wrote one, a title, with the `[!NOTE]` text itself hidden while the caret is away from that line. The five GitHub types (Note, Tip, Important, Warning, Caution) are recognised in any letter case, and everything that GitHub shows as a plain quote stays a plain quote here, with one deliberate exception: a title after the marker (`> [!WARNING] Data loss`) is accepted. Print, PDF and HTML export show the same callouts from the document text alone, and the file on disk is never changed.

**Requirements**

*Recognition (all in `DownwriteCore`, tested on Linux)*

- **R1** — A block quote is a callout when all of these hold: it is top-level (not inside another quote, a list item or a table cell); its first block is a paragraph whose first line, after the quote prefix, is the marker `[!TYPE]`, where the quote prefix is `>` with at most one space or tab after it and then at most three more spaces (four or more is an indented code line); `TYPE` is `NOTE`, `TIP`, `IMPORTANT`, `WARNING` or `CAUTION` in any ASCII letter case; the marker is plain text, not a link (a document that defines a reference named `!note` makes `[!NOTE]` a link, and the quote stays plain); and the marker is followed by the end of the line, or by spaces or tabs and then a title. Anything else after `]`, such as `+`, `-`, `:` or `\`, means it is not a marker.
- **R2** — A marker alone on its line is not enough. The quote is a callout only if something follows the marker: a non-blank title on the marker line, or at least one non-blank line later in the same quote (a following line with its own `>`, a lazy continuation line without one, or any later block such as a list or a code block). `> [!NOTE]` on its own, or followed only by empty `>` lines, is a plain quote. This is GitHub's behaviour, and it also means a quote becomes a callout the moment its first body character is typed.
- **R3** — The title is the text on the marker line after the marker and the whitespace that follows it, trimmed at the end. It is ordinary inline Markdown (emphasis, code, links) and nothing else on the marker line is special. A callout with a title and no body is a callout.
- **R4** — A quote that is not a callout is unchanged: same bar, 16 pt indent per depth, `> ` hiding, nested quotes, and a code block inside. The reference cases in *Behaviour details* (part 2) are the acceptance corpus.
- **R5** — `MarkdownAnalysis` gains a record per callout (kind, whole range, marker line, the hidden marker range, the title range if any) with the same kind of lookups `codeBlocks` has (by line, by selection). The editor and the export decide what is a callout with one shared rule in `DownwriteCore`, and a test feeds the corpus to both and requires the same answer.

*Editor*

- **R6** — While the selection is away from the marker line, the marker line shows: the quote bar's place taken by the callout colour, then a drawn icon, the drawn type name (bold, in the callout colour), and, if there is a title, the title as real text after it (bold, in the callout colour, with inline formatting applied). The characters `[!TYPE]` and the whitespace after them are hidden (0.1 pt clear font, never deleted), so the text, undo, find and copy see the file exactly as written.
- **R7** — The first nesting level of the bar is drawn in the callout's colour for every line of the callout. A plain quote nested inside a callout keeps the ordinary quote-bar colour for its own, deeper bar. Body lines look exactly as quote lines do today (indent, text colour, hidden `> `); paragraphs, inline formatting, lists and code inside a callout behave as inside a quote.
- **R8** — The five callouts differ in more than colour: each has its own icon shape, and the type name is always drawn, so the type can be read with no colour at all. A test renders the five icons in one colour and requires them to be pairwise different.
- **R9** — While the selection touches the marker line (inclusive of both ends, the rule every other marker follows), the literal line shows: the `> ` and `[!TYPE]` in the marker colour, the drawn icon and type name not drawn, the title still styled as a title. The bar stays in the callout colour, so the quote does not flicker between plain and callout. When the selection leaves the line the label comes back.
- **R10** — Reveal is per marker line only. Moving the caret into or out of a callout re-styles that marker line and no other line, and moving it between body lines re-styles nothing for the callout.
- **R11** — Typing a marker onto an existing quote makes it a callout, and deleting or changing a character of the marker turns it back into a plain quote, on the same re-analysis that every edit already triggers. Pressing Return at the end of the marker line continues the quote with `> ` as it does today.
- **R12** — The Markdown source view (⌘/) is unchanged: plain monospaced text, with no icon, label, colour or bar.
- **R13** — A callout is not a fold region. It hides and shows with the heading it sits under: lines hidden by a fold draw no icon, label or bar, and opening the fold brings them back. Folding behaviour is otherwise unchanged.
- **R14** — When the caret moves into a callout from outside it, or from one callout into another, VoiceOver is sent an announcement "Note callout" (the type's name plus "callout"). It is not repeated while the caret stays inside the same callout, and not sent in the source view. The announcement goes through the same seam the "Copied code block" announcement uses, so a test can read it.

*Colours*

- **R15** — The five callout colours are derived from the page's `Palette` and add no stored field to `Palette`, `ThemeDefinition` or `StoredTheme`: an already-stored imported theme loads unchanged and gets callout colours. A function in `DownwriteCore` takes a palette and a kind and returns an opaque colour; the app turns it into an `NSColor`, so nothing in `Sources/Downwrite` picks a callout colour of its own.
- **R16** — In every built-in theme, each callout colour has a contrast ratio of at least 4.5 against the page and any two of the five are perceptibly different (the plan fixes the metric and floor from the built-in values and a test asserts it). In every imported theme, including the 300 random themes `VSCodeThemeTests` already generates, each colour has a contrast ratio of at least 3.0 against the page (two colours may converge on a page whose luminance is near 0.18, where only black or white can reach the floor; the icon and the type name still tell them apart).
- **R17** — Switching theme or appearance repaints callouts in the new theme's colours.

*Export*

- **R18** — Print, Export as PDF and Export as HTML show a callout as a callout: a block quote with a bar in the callout colour, a first line in the callout colour and bold weight that reads the type name followed by the title if there is one, then the body. The literal `[!NOTE]` text does not appear for a callout, and does appear unchanged for a quote that is not one. There is no icon in the export. The colours come from the fixed light palette through the same function as R15, and the output depends on the document text alone (no theme, setting, fold or source view).
- **R19** — Callout markup passes through `HTMLSanitizer` unchanged in meaning, its adversarial and random-mutation tests stay green, and a callout does not break across a printed page where it fits on one (the rule block quotes already have).

*Does not change*

- **R20** — The file on disk, the document's edited state, folding, the source view, table and diagram overlays, the contents sidebar, the code-block copy control, external-change reload and every plain quote behave as before. Word count and the contents sidebar are not changed by this feature.

**Out of scope**

- User-defined callout types, a settings pane, and a menu command or shortcut that inserts a callout (Format ▸ Block Quote still toggles `> `).
- Obsidian's wider type set (`info`, `success`, `question`, `danger`, `bug`, `example`, `quote`…), and foldable `[!note]+` / `[!note]-` callouts. They stay plain quotes, as they do on GitHub.
- Callouts inside a list item, inside another quote, or in a table cell. GitHub does not render those either ("Alerts cannot be nested within other elements").
- A background tint behind a callout (decided: bar, icon and label only).
- Syntax highlighting (DW-003), focus mode (DW-007), and the wider accessibility audit (DW-011), which this change only feeds with the one label it draws and the announcement.
- The open bug that fence lines of a code block inside a quote never hide (`docs/backlog-items/BUG-fence-in-quote-or-list-marker-line-not-hidden.md`). A code block inside a callout behaves exactly as inside any quote today; the bug gets its own change later and fixes both.
- Icons in the export, and a `FEATURE-LIST.md` row, which is owed only once the feature is tagged in a release.
- Matching GitHub for `> [!NOTE]\` (a backslash after the marker). GitHub drops the hard break and still shows a callout; here it is a plain quote.

**Decision:** not yet decided. Awaiting approve or revise.

---

author: Derrick Wheals
created: 2026-11-28T01:29:44Z

---

*Migrated from Todoist — posted 2026-10-12 by the agent*

**Spec drafted for DW-006 (part 2 of 2)** (status: draft, not yet approved). Source: `docs/changes/2026-10-12-github-style-callouts/spec.md`. Part 1 has the summary, requirements R1 to R20 and out of scope.

**Design**

*Interfaces* (names are indicative; the plan fixes them)

`DownwriteCore`:

- `public enum CalloutKind: String, CaseIterable, Sendable` with `note, tip, important, warning, caution`; `title` ("Note", "Tip", "Important", "Warning", "Caution"); `init?(marker:)` that takes `"note"`, `"NOTE"`, `"Note"`…
- `public struct CalloutInfo: Equatable, Sendable`: `kind`, `range` (marker line start to the last line's content end), `firstLine` (the marker line) and `lastLine`, `markerRange` (`[!TYPE]` plus the whitespace after it, up to the title or the end of the line; this is what hides), `titleRange` (nil when there is no title).
- `MarkdownAnalysis.callouts: [CalloutInfo]` (document order, ranges never overlap) with `calloutIndex(containingLine:)`, `callout(containingLine:)` and `calloutIndex(touching:)` (a selection; for the announcement), binary searches like `codeBlockIndex`.
- `StyleFlags.calloutMarker` on the hidden marker (a `Marker` whose `reveal` is the marker line, exactly like the line's `>` marker, so `hiddenMarkerIndices`, `lastHidden` and the existing "restyle only the lines whose markers flipped" logic in `selectionChanged` need no change) and `StyleFlags.calloutTitle` on the title text.
- A shared recogniser (for example `CalloutSyntax`) used by both `MarkdownAnalyzer.blockQuote` and `DocumentRenderer`, so R5 holds by construction.
- `public extension Palette { func calloutColor(_ kind: CalloutKind) -> RGBA }`: five fixed hues (blue, green, purple, amber, red; Downwrite's own values, not a third-party palette, so no new licence entry), mixed toward the page's text colour and nudged with `ensuringContrast`. Pure, tested on Linux.
- `DocumentRenderer`: a callout emits `<blockquote class="callout callout-note">` whose first child is `<p class="callout-title">` (type name, then the title's inlines), then the body blocks. `PrintStyle` gains the matching rules for the five kinds.

`Sources/Downwrite`:

- `MarkdownStyler`: lines of a callout get `.dwQuoteBarColor` = the callout colour; the marker line, while its marker is hidden, gets a `.dwCallout` attribute (`CalloutMark`: kind, colour, icon, type name) on its first character. With a title, a `.kern` on that character reserves the room the icon and type name take, the way the task checkbox reserves its column; without one nothing follows on the line. `.calloutTitle` runs are bold in the callout colour. Everything stays inside `applyLine`/`lineLook`, so folded lines (`collapsedAttributes`) and the source view (`styleSource`) drop it automatically.
- `DWLayoutManager`: draws the bar's first level in the callout colour (deeper levels keep `quoteBar`) and a `drawCalloutLabels` pass in `drawCustomBackgrounds` (icon and type name at the attributed character's x, on its baseline), with `calloutLabelRect(forCharacterAt:)` for tests, like `checkboxRect`.
- `EditorCoordinator`: `selectionChanged` compares `analysis.calloutIndex(touching:)` before and after and sends the R14 announcement. No new restyle path.

*Data*

No stored data and no migration. `StoredTheme` and `Palette` are unchanged (R15). Nothing is written to preferences.

*Files and components involved*

- `Sources/DownwriteCore/Analysis.swift` — `CalloutKind`, `CalloutInfo`, `MarkdownAnalysis.callouts` and lookups, two `StyleFlags`.
- `Sources/DownwriteCore/MarkdownAnalyzer.swift` — `blockQuote` records callouts and their markers (only when `ctx.quoteDepth == 0 && ctx.listDepth == 0` and not `cellMode`).
- `Sources/DownwriteCore/Callouts.swift` (new) — the shared recogniser and the colour function.
- `Sources/DownwriteCore/DocumentRenderer.swift`, `PrintStyle.swift`, `HTMLSanitizer.swift` (tests only, unless `class` needs allowing) — export.
- `Sources/Downwrite/MarkdownStyler.swift`, `DWLayoutManager.swift`, `EditorView.swift` (coordinator), `EditorTextView.swift` only if the announcement needs it — the editor.
- `Tests/DownwriteCoreTests`: new `CalloutTests.swift` (corpus, lookups, colours, shared-rule parity), plus `ThemeCatalogTests`, `VSCodeThemeTests`, `DocumentHTMLTests`, `PrintStyleTests`, `HTMLSanitizerTests`.
- `Tests/DownwriteTests`: `StylerTests`, `DrawingTests` (bar colour, label, icons pairwise different, theme switch), `SourceViewTests`, `FoldTests`, a new callout editor test (reveal restyles one line, typing and deleting a marker, announcement), `AppTests` if needed.
- `Sources/Downwrite/SelfTestCallout.swift` and `Tests/Fixtures/callouts.md` (new) — the real-app step and the fixture of the corpus.
- `README.md` — a short feature note, which also says that a title after the marker is a Downwrite extension that GitHub shows as a plain quote.
- `FEATURE-LIST.md` — one row, only after the release tag exists. Until then the row is owed.
- `docs/ROADMAP.md` — DW-006 status, at the workflow's own gates.

*Behaviour details*

Answers to the intent's open questions: (1) five types, no others, unknown types stay plain; (2) any letter case yes, a title yes, foldable no (plain, as on GitHub); (3) marker on the first line of the first paragraph only, a title allowed, top level only, an empty callout is a plain quote; (4) bar, icon, type name and title in the callout colour, no tint, colours derived from the page with no new `Palette` fields, which is how imported VS Code themes get them; (5) the marker line only; (6) a callout is not a fold region; (7) export is in this change, without icons; (8) the fence-in-quote bug stays separate.

The corpus below was run through GitHub's own renderer (`gh api markdown`, `mode=gfm`) on 2026-10-12 and the Downwrite result is what R1 to R3 produce. "Differs" marks the cases where Downwrite deliberately does not match GitHub. These become the cases of `CalloutTests` and the lines of `Tests/Fixtures/callouts.md`. Each input is followed by a body line `> body` unless stated.

- `> [!NOTE]` — GitHub: callout. Downwrite: callout, "Note".
- `> [!note]`, `> [!Note]` — GitHub: callout. Downwrite: callout.
- `>[!NOTE]` and `>body` (no space) — GitHub: callout. Downwrite: callout.
- `>  [!NOTE]` (two spaces), `>    [!NOTE]` (four spaces in all) — GitHub: callout. Downwrite: callout.
- `>     [!NOTE]` (five spaces: indented code) — GitHub: plain. Downwrite: plain.
- `> [!NOTE]` with trailing spaces — GitHub: callout. Downwrite: callout.
- `> [!NOTE]` then `>` then `> body` — GitHub: callout. Downwrite: callout.
- `> [!NOTE]` then `body` (lazy continuation) — GitHub: callout. Downwrite: callout.
- `> [!NOTE]` then a list, or a fenced code block, in the quote — GitHub: callout. Downwrite: callout.
- `> [!NOTE]` then `> [!TIP]` then `> body` — GitHub: Note callout, second marker is text. Downwrite: same.
- `   > [!NOTE]` (three spaces before `>`) — GitHub: callout. Downwrite: callout.
- `> [!NOTE] My title` then `> body` — GitHub: plain, marker shown. Downwrite: callout "Note" with title "My title" (**differs**).
- `> [!NOTE] My title` alone — GitHub: plain. Downwrite: callout with title (**differs**).
- `> [!NOTE]` alone, or then only `>` — GitHub: plain. Downwrite: plain.
- `> [!INFO]` — GitHub: plain. Downwrite: plain.
- `> [!NOTE]+`, `> [!NOTE]-` — GitHub: plain. Downwrite: plain.
- `> [!NOTE]: x` — GitHub: plain (a reference definition). Downwrite: plain.
- `> [! NOTE]` — GitHub: plain. Downwrite: plain.
- `> **[!NOTE]**` — GitHub: plain. Downwrite: plain.
- `> hello` then `> [!NOTE]` — GitHub: plain. Downwrite: plain.
- `> intro`, `>`, `> [!NOTE]` — GitHub: plain. Downwrite: plain.
- `- item`, then an indented `> [!NOTE]` — GitHub: plain. Downwrite: plain.
- `> > [!NOTE]` — GitHub: plain. Downwrite: plain.
- `> [!NOTE]` with `[!note]: https://x` defined elsewhere — GitHub: plain (a link). Downwrite: plain.
- `> [!NOTE]\` (backslash) — GitHub: callout. Downwrite: plain (**differs**, out of scope).

Other details:

- A title that is only whitespace is not a title. A title that wraps shows its wrapped lines hanging at the quote's indent, like any wrapped quote line. A title may contain `[!TIP]` or any text; only the first `[!TYPE]` on the first line is a marker.
- With a title, the room for the icon and the type name is a `.kern` on the marker line's first character, measured from the label's font, so the title starts one gap after the name. A title the author is editing is ordinary text; the caret is in it, so the marker line is revealed (R9).
- A nested plain quote inside a callout (`> > x`) keeps its deeper bar in the ordinary quote colour; the callout's own bar is level 1. Lines of a callout that carry `> > ` keep `> ` hiding as they do today.
- Hidden text is copied with the rest: ⌘C of a selection that spans the marker includes `[!NOTE]`, the same as for any hidden syntax.
- The announcement names the type, not the title ("Warning callout"); the title is read as the line's text. The literal marker is part of the text VoiceOver reads on the marker line, as every hidden marker is today. A real VoiceOver pass is owed until someone runs one (DW-011 covers the wider audit).
- Performance: recognition runs once per top-level quote during the existing analysis, using the quote's first line and its first paragraph; no extra scan of the document and no per-keystroke work beyond the analysis that already runs.
- Export title line: `<p class="callout-title">Warning Data loss</p>` with the type name in its own `<span class="callout-type">` so the two read as a name and a title; text is escaped like all document text, and the three reserved sentinel characters stay impossible in the output.

**Flags**

- **A title after the marker departs from GitHub.** The intent's problem is that "the author sees something different from the reader". For `> [!WARNING] Data loss` GitHub shows a plain quote with the literal marker, while Downwrite (and its exports) show a callout. Chosen on 2026-10-12 over GitHub-exact. Everything else in the corpus matches GitHub, and the README will say titles are a Downwrite extension. The intent does not need amending: its open question 2 left titles open and its "Not in this change" list does not exclude them.
- **The type must stay readable without colour (intent).** Taking a title would have let a title replace the type name; the choice was to keep the type name and add the title after it, so R6 and R8 meet the intent as written.
- **Sequencing (ROADMAP).** This change works in the styler, the analyzer and `DWLayoutManager`, so per the roadmap it must not run in parallel with DW-003 or DW-007. DW-012 (the last change in these files) is already released.
- **Working tree.** `docs/ROADMAP.md` has uncommitted edits (Todoist IDs) and `docs/backlog-items/BUG-fence-in-quote-or-list-marker-line-not-hidden.md` is untracked. Neither is touched here, and the approval commit takes `spec.md` only.

**Verification**

"Working" means all of the following hold on a Mac with the display awake (`caffeinate -u -t 2`, `caffeinate -d` first, per CLAUDE.md).

1. `scripts/linux-test.sh` is green, including the new `CalloutTests` (the whole corpus above, the parity of editor and export, the lookups) and the colour tests for the six built-in themes and the 300 random imported themes.
2. `swift test` is green on macOS, including the callout editor tests (reveal re-styles exactly one line, typing and deleting a marker flips callout and plain quote, the announcement text, hidden lines draw nothing, the source view draws nothing) and `DrawingTests` (bar colour in the callout colour, the five icons pairwise different, the label's pixels sit on the marker line, a theme switch changes the colours).
3. `scripts/ci-local.sh --shots` is green, and its real-app step (`SelfTestCallout.swift`, run from an isolated-bundle-ID copy, a fresh ID each run) opens `Tests/Fixtures/callouts.md` and reports: every row of the corpus classified as above; the caret on a marker line shows the literal and the label returns when it leaves; folding the heading above a callout hides it and unfolding restores it; the source view shows plain text.
4. By eye, with `dist/Downwrite.app` and the fixture, in Downwrite light and dark, Catppuccin Latte and Mocha, Radix light and dark, and one imported VS Code theme: five callouts that are told apart by icon and name as well as colour; titles in bold callout colour; body text, lists and code inside read as quote text does today; plain-quote rows from the corpus look exactly as before; screenshots land in `docs/screenshots/` only through the usual `[shots]` route.
5. Export: File ▸ Export as HTML… and Export as PDF… of the fixture. The callout rows show the coloured bar, the type name and the title and not `[!NOTE]`; the plain-quote rows still show their literal text; the output is the same light page with the app in dark mode, with folds closed and with the source view on.
6. Cross-check with GitHub: `gh api markdown -f mode=gfm -f text="$(cat Tests/Fixtures/callouts.md)"` shows a `markdown-alert` for each corpus row marked "callout" for both, and none for the rows marked plain for both. The titled rows are the only ones where the editor shows a callout and GitHub does not.
7. VoiceOver: with VoiceOver on, moving the caret into a callout speaks "Note callout" once. If no one has run this by review time, `review.md` says it is still owed rather than claiming it.

**Decision:** not yet decided. Awaiting approve or revise.

---

author: Derrick Wheals
created: 2026-11-28T01:30:01Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**In review for DW-006** (review done, no PR yet)

Change: `docs/changes/2026-10-12-github-style-callouts/` in the downwrite repo, on branch `change/2026-10-12-github-style-callouts`. Track: feature. Intent accepted 2026-10-12, spec approved 2026-10-12, plan approved 2026-10-13, build done.

`review.md` (2026-10-13, fresh-context reviewer): 1 Important finding, fixed in `e0bdc5e` with a test that failed before and passes after; 3 nits, 1 fixed and 2 open. `pr:` is still blank. `review.md` and an edit to `plan.md` were uncommitted in the working tree when this card was moved.

---

author: Derrick Wheals
created: 2026-11-28T01:30:18Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Done** — merged in PR #21 on 2026-10-13 and tagged v0.9.5. The change folder is `docs/changes/2026-10-12-github-style-callouts/` (intent `merged: 2026-10-13`); the FEATURE-LIST row and the roadmap status were updated in `e76ab79`. Still owed by hand, as `review.md` records: the VoiceOver pass, the fixture in the other themes, and the dark-mode HTML/PDF export check.

---

author: Derrick Wheals
created: 2026-11-28T01:30:36Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjfjH4QfpgpMcRq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d818b8069db12a6e96dee. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
