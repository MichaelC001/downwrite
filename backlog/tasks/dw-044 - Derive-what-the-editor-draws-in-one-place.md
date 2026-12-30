---
id: DW-044
title: Derive what the editor draws in one place
status: To Do
assignee: []
created_date: '2026-12-30T01:02:45Z'
labels:
  - architecture
dependencies: []
references:
  - Sources/Downwrite/EditorView.swift
  - Sources/Downwrite/EditorFolding.swift
  - Sources/Downwrite/MarkdownStyler.swift
priority: medium
type: chore
workflow_history:
  - at: '2026-12-30T01:02:45Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Five functions each update part of `PreviewState` (heights, collapsed blocks, folded lines, fold headers) in their own order: `reanalyze`, `selectionChanged`, `reservedHeightsChanged`, `applyFoldState` and `refreshFoldCoverage`. Some call one another, and `selectionChanged` has branches that return early. A new display feature has to be added to each path, and an early return can skip it: a callout entered while a table's Markdown closed was never announced until e0bdc5e.

The idea is a pure derivation of the whole look from text, selection, folds, source view and reserved heights, compared with the previous look to say which lines to restyle. It could be tested on Linux.

**Watch:** this is the largest change from the review, in the most edited production file. Keep DW-024's rule that a restyle writes only what changed, and the ordering between hidden lines, overlay sync, heights and repositioning. Announcements are effects of a move, not part of the look. Decide the shape together with the card and grid placement task.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Worth exploring**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Reserved heights, collapsed blocks, folded lines and fold headers are derived by one function and not updated piecemeal
- [ ] #2 The lines to restyle come from comparing the previous look with the new one
- [ ] #3 The derivation is covered by Core tests that run on Linux
- [ ] #4 `TypingStabilityTests`, `FoldTests`, `SourceViewTests` and `CalloutEditorTests` pass
<!-- AC:END -->
