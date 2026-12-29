---
id: DW-013
title: 'File ▸ Move To… fails with a ViewBridge error'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'user report, 2026-10-14'
  - 'https://app.todoist.com/app/task/6hm3gM7M66gfvXVq'
type: bug
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Choosing File ▸ Move To… shows an alert instead of the move panel: "Cannot display the move panel. The operation couldn't be completed. (com.apple.ViewBridge.error error 14.)" The document is not moved.

**Outcome:** File ▸ Move To… shows the move panel and moves the document.

**Watch:** found by hand while testing DW-002, on the installed `/Applications/Downwrite.app`. Not known to be caused by DW-002: that change touches no document, menu, `Info.plist`, entitlements or signing code, and the only `NSDocument` call it added (`save(withDelegate:)`) is reachable only from its paste-into-an-untitled-document sheet. It is not ruled out either, because no pre-DW-002 build was tried. The save panel behind Save… worked in the same session. First things to check: whether it also fails in the released, Developer ID signed and notarised build (`scripts/build-app.sh` signs ad-hoc, with no hardened runtime, unless `SIGN_IDENTITY` is set) and in a build from before DW-002; whether the other system panels (Open, Export) work; and the macOS version (the development Mac runs a pre-release macOS 27.0.1, and ViewBridge is the out-of-process service that hosts these panels). Move To… is the system's `NSDocument` command supplied by SwiftUI's `DocumentGroup`, so there may be no app code to fix, only a signing or configuration cause.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:35Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hm3gM7M66gfvXVq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d811f8cffc54b65afb415. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
