---
id: DW-009
title: 'Localisation'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-009--localisation'
  - 'https://app.todoist.com/app/task/6hjfjH6w5mHHQ2xq'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Downwrite is English-only with no String Catalog. SwiftUI literals pick up a catalog with little work, so a first set of languages is not a big job.

**Watch:** ongoing cost is higher than the first pass (re-translation and native review per UI string change). AppKit strings (alerts, table-grid menus) need `NSLocalizedString`. The e2e self-test checks Settings tabs by window title, so tests must pin the locale. RTL needs the custom-drawn bars/checkboxes/table grid checked. Touches nearly every app file, so do it alone or last. Perhaps wait for evidence of demand.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:32Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjfjH6w5mHHQ2xq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81a094e0c5b285d769da. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
