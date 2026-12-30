---
id: DW-047
title: Let the code copy control own its state
status: To Do
assignee: []
created_date: '2026-12-30T01:02:47Z'
labels:
  - architecture
dependencies: []
references:
  - Sources/Downwrite/EditorCodeCopy.swift
  - Sources/Downwrite/DWLayoutManager.swift
  - Sources/Downwrite/EditorView.swift
priority: low
type: chore
workflow_history:
  - at: '2026-12-30T01:02:48Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The copy control's state is six open properties on `DWLayoutManager` (`codeBlocks`, `hoveredCodeBlock`, `activeCodeBlock`, `copiedCodeBlock`, `pointerOnCopyControl`, `copyControlStyle`), but `EditorCodeCopy.swift` decides when they change. State changes there have to record the control frames before and redraw the old and new ones after, and `selectionChanged` has to capture the frames before its restyle for the same reason.

**Watch:** this code works, is well tested and has one user. The review's advice is to do it only when a second drawn control needs the same thing. Moving the pointer or caret must still never touch the text storage, and only the old and new control rectangles may be redrawn.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Speculative**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Which blocks show a control, their frames, the tick timer and the redraws are owned by one module
- [ ] #2 `DWLayoutManager` no longer has the six copy control properties
- [ ] #3 `selectionChanged` no longer captures control frames
- [ ] #4 `CodeCopyTests` and the copy control cases in `DrawingTests` pass
<!-- AC:END -->
