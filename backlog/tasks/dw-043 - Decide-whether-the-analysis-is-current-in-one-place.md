---
id: DW-043
title: Decide whether the analysis is current in one place
status: To Do
assignee: []
created_date: '2026-12-30T01:02:44Z'
labels:
  - architecture
dependencies: []
references:
  - Sources/Downwrite/EditorView.swift
  - Sources/Downwrite/EditorFolding.swift
  - Sources/Downwrite/TableOverlay.swift
  - Sources/Downwrite/EditorCodeCopy.swift
  - Sources/Downwrite/EditorImages.swift
priority: high
type: chore
workflow_history:
  - at: '2026-12-30T01:02:45Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Twenty-five sites in the app target decide whether `analysis` matches the text by comparing `analysis.length` with the text storage's length: `EditorFolding` 9, `TableOverlay` 5, `EditorView` 3, `EditorImages` 3, `EditorCodeCopy` 2, and one each in `EditorTextView`, `EditorImageDrag` and `Previews`. Every new feature has to remember the check.

The check is also wrong for an edit that keeps the length. Above 400,000 UTF-16 units `textDidChange` delays the analysis by 150 ms, so after replacing one character with another a command in that gap can use old offsets on new text. **This is from reading the code and has not been reproduced.** The coordinator already knows the truth: a pending `debounce` means the analysis is stale.

**Watch:** callers differ in what they need. Some do nothing when it is stale, some run the pending analysis first (`flushPendingAnalysis`), and `canPasteImages` deliberately answers yes. The analysis is also held back while an input method is composing. The table cell checks in `TableGrid` and `MarkdownStyler.styleCell` concern a cell's own analysis and are not part of the 25.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Strong**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No feature code compares the analysis length with the text length to judge freshness
- [ ] #2 After a same-length edit in a document over 400,000 UTF-16 units, the analysis is reported as stale until it has been redone
- [ ] #3 A test covers that same-length edit and fails with the length comparison restored
- [ ] #4 Callers can ask either for a current analysis or none, or for the pending analysis to run first
- [ ] #5 Existing app tests pass
<!-- AC:END -->
