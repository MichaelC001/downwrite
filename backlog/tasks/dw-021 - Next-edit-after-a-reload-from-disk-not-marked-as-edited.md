---
id: DW-021
title: 'Next edit after a reload from disk not marked as edited'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'DW-002 plan, Deviations (step 14), docs/changes/2026-10-13-paste-and-drop-images/plan.md'
  - 'https://app.todoist.com/app/task/6hmGwrq6j7CG2Wpq'
type: bug
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
After a document is reloaded from disk with `revert(toContentsOf:)` (what `checkForExternalChange` does when another app rewrites the file, and what the real-app test does), the `NSDocument` does not reliably record the next edit as an edit. Found in the DW-002 real-app step: a typed character stayed unmarked for 5 s in 3 of 3 control runs, and a paste right after the reload was unmarked in 3 of 7 runs, while a plain `apply` and typing later in the same step were marked within about 100 ms. Typing behaves like the paste, so it is not specific to images, and a typed-and-undone "settling" character did not cure it.

**Outcome:** the first edit after an external reload marks the document as edited, so closing the window asks to save.

**Watch:** not investigated. The worry is real use: if the first edit after another app rewrote the file does not mark the document, closing it may not ask to save that one edit. First find out whether the real app does it or only the self-test's flow. Write the test against the document, not the SwiftUI binding. Files involved: `EditorCoordinator.checkForExternalChange()` and `update(text:settings:)` in `Sources/Downwrite/EditorView.swift`.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:40Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrq6j7CG2Wpq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d815f935ee2dfeeb0f63b. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
