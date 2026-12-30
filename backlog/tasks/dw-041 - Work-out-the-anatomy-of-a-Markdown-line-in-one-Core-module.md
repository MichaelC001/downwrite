---
id: DW-041
title: Work out the anatomy of a Markdown line in one Core module
status: To Do
assignee: []
created_date: '2026-12-30T01:02:42Z'
labels:
  - architecture
dependencies: []
references:
  - DW-017
  - DW-027
  - Sources/DownwriteCore/Analysis.swift
  - Sources/DownwriteCore/MarkdownAnalyzer.swift
  - Sources/DownwriteCore/ImageInsertion.swift
  - Sources/DownwriteCore/FenceEditing.swift
  - Sources/DownwriteCore/DocumentHTML.swift
priority: high
type: chore
workflow_history:
  - at: '2026-12-30T01:02:43Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`LineStyle` (`Sources/DownwriteCore/Analysis.swift`) gives a line's kind, quote depth and list prefix length, but not where its content starts after the quote and list prefix, whether a heading is ATX or setext, or whether a fence line opens or closes. Modules that need to know scan the characters again, and the copies disagree:

- Fence open and close: `MarkdownAnalyzer` 417, `FenceEditing` 11, `DocumentHTML.protectFootnoteDefinitions` 73.
- Setext underline: `MarkdownAnalyzer` 353, `ImageInsertion` 414, `DocumentHTML` 77.
- ATX heading: `MarkdownAnalyzer` 338 and 348, `ImageInsertion` 395.
- Start of content: `ImageInsertion` 439; the analyzer's `firstNonSpace` stops at `>` or a list marker.

DW-017 shows the cost: commit 557f08a corrected the ATX guess in image placement only, and the analyzer still has the old one. DW-027 is caused by the missing content start.

**Watch:** `TableTails` and footnote protection run before the final parse, so they can share the rules but not ask the analysis. Formatting commands stay pure `(text, selection)` functions (CLAUDE.md). What a hidden fence looks like beside a quote bar or list marker is a separate decision that belongs to DW-027.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Strong**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Quote and list prefix, content start, heading form and fence role are each decided by one implementation in DownwriteCore
- [ ] #2 `ImageInsertion`, `FenceEditing`, `DocumentHTML` and `MarkdownAnalyzer` no longer have their own fence, setext or ATX scanning
- [ ] #3 The DW-017 examples are recognised as setext headings by the analyzer
- [ ] #4 A Core test corpus covers each construct at top level, in a quote, in a list item and in a list inside a quote
- [ ] #5 Existing Core and app tests pass
<!-- AC:END -->
