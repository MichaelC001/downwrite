---
id: DW-045
title: Share the placement of preview cards and table grids
status: To Do
assignee: []
created_date: '2026-12-30T01:02:46Z'
labels:
  - architecture
dependencies: []
references:
  - Sources/Downwrite/Previews.swift
  - Sources/Downwrite/TableOverlay.swift
  - Sources/Downwrite/EditorView.swift
priority: medium
type: chore
workflow_history:
  - at: '2026-12-30T01:02:46Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`DiagramOverlay` (`Previews.swift`) and `TableOverlay` each work out where a view goes under its block's last line, twice each: once in `reposition` and again in `layoutProblems`. They also have an identical `availableWidth` and their own handling of lines hidden by folds and of reserved heights. `EditorCoordinator` runs both in a fixed order (hidden lines, sync, heights, restyle, reposition) and merges the heights by hand. Folding had to be added to both, and earlier card and grid misplacements were fixed separately.

**Watch:** share only the placement. Cards are keyed by line and render asynchronously; grids are ordered, interactive and synchronous, and have side gutters. `DiagramOverlay.reposition` does not check that the analysis is current, while `TableOverlay.reposition` does.

**Nearby, possibly its own small change:** `MarkdownAnalysis.collapsibleExtent` rebuilds and sorts `previewBlocks` each time, and `MarkdownStyler.applyLine` calls it for every visible line, so the cost grows with lines times blocks. Its real cost is unmeasured.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Worth exploring**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The position under a block's last line and the column width are computed in one place for cards and grids
- [ ] #2 Hiding by folds and reserving height go through that same place
- [ ] #3 `EditorCoordinator` no longer merges two sets of heights
- [ ] #4 Placement is tested with a plain view, without Mermaid or a table grid
- [ ] #5 `TableLayoutTests`, `HTMLCardTests` and `FoldTests` pass
<!-- AC:END -->
