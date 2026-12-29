---
id: DW-019
title: 'Stalled file promise blocks the image queue'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels:
  - risk
dependencies: []
references:
  - 'DW-002 review, 2026-10-14 (docs/changes/2026-10-13-paste-and-drop-images/review.md, not checked by the reviewer)'
  - 'https://app.todoist.com/app/task/6hmGwrpHHmVvMpVH'
type: spike
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Photos and Safari hand a dragged image over as a file promise. `PromisedFiles.wait()` (in `Sources/Downwrite/EditorImageDrag.swift`) waits for the source app to deliver it with no timeout. If the source never completes the promise, for example because it hangs or crashes mid-drag, that window's image job never finishes and every later paste and drop in the window queues behind it. Not seen happening; found by reading the code in the DW-002 review.

**Outcome:** a stalled promise cannot block later pastes and drops: it is given up, with a notice that names the file, and the queue carries on.

**Watch:** confirm it can happen first (quit the source app in the middle of a drag from Photos or Safari). The real receive cannot be driven by the tests, because AppKit raises an exception for `receivePromisedFiles` outside a live drop; `EditorCoordinator.promiseStarter` is the seam for everything else, so the check is by hand. The length of the timeout is a decision: a large export from Photos can take a while.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:38Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrpHHmVvMpVH. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81d1b0dff8910be022e5. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
