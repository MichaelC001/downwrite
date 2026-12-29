---
id: DW-020
title: 'Replace All while an image paste is pending'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels:
  - risk
dependencies: []
references:
  - 'DW-002 review, 2026-10-14 (docs/changes/2026-10-13-paste-and-drop-images/review.md, not checked by the reviewer)'
  - 'https://app.todoist.com/app/task/6hmGwrpH6wmwwQ7q'
type: spike
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
While a pasted or dropped image is still being made, the editor keeps the place it will go by moving it through every edit, in `EditorCoordinator.textView(_:shouldChangeTextIn:replacementString:)`. That delegate method is for a change to a single range. A multi-range change such as Find ▸ Replace All is reported through the plural form, and nobody has checked how `NSTextView` calls the delegate then. If it passes the ranges in pre-edit coordinates, or only the first one, the link would land in the wrong place. Never tried: it needs a real Find bar.

**Outcome:** a Replace All made while an image is being made leaves the link where the paste was made, and no text of the person's is replaced by it.

**Watch:** by hand in a desktop session, using a large image so the job stays busy while the Find bar runs. A reload from disk is already handled (fixed in the DW-002 review, `moveImagePlaces`); this is the other way text can change under a pending job.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:39Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrpH6wmwwQ7q. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81f69d61daa677433c1d. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
