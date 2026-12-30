---
id: DW-042
title: Move the image paste and drop queue out of EditorCoordinator
status: To Do
assignee: []
created_date: '2026-12-30T01:02:43Z'
labels:
  - architecture
dependencies: []
references:
  - DW-019
  - DW-020
  - Sources/Downwrite/EditorImages.swift
  - Sources/Downwrite/EditorImageDrag.swift
  - Sources/Downwrite/EditorView.swift
  - Sources/DownwriteCore/TextDiff.swift
priority: high
type: chore
workflow_history:
  - at: '2026-12-30T01:02:44Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The image queue is a complete module with no interface of its own. Its 13 members sit open on `EditorCoordinator`: `imagePasteboard`, `imageClock`, `imageTimeZone`, `imageMaxBytes`, `imagePrepare`, `onImageNotice`, `requestSave`, `promiseStarter`, `imageQueueTail`, `pendingImageJobs`, `nextImageJobID`, `imageWindowClosed` and `imageCloseObserver`. Any code that writes the text also has to know that pending places exist: a reload from disk bypassed the place tracking until 557f08a called `moveImagePlaces` from `applyExternalText`.

`EditorCoordinator.movedThrough` also repeats the point arithmetic of `TextDiff.map`, with extra rules for a target selection that is typed over.

**Watch:** DW-019 (stalled file promise) and DW-020 (Replace All while a paste is pending) change this same code, so agree the order. `imagePasteboard` is also read by the URL-over-selection paste in `EditorTextView`. Keep a queued job aimed at its predecessor's caret, and the real file-promise receive inside `performDragOperation` (CLAUDE.md).

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Strong**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The jobs, their remembered places, the save-first step, file promises and notices are owned by one module per window
- [ ] #2 `EditorCoordinator` no longer declares the queue's state or its test seams
- [ ] #3 Every text change, including a reload from disk, reaches the queue through one entry point
- [ ] #4 Moving a remembered place through edits is tested without a window
- [ ] #5 The image paste, drop and intake tests pass
<!-- AC:END -->
