---
id: DW-001
title: 'Export and print'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-001--export-and-print'
  - 'docs/changes/2026-10-10-export-and-print/'
  - 'https://github.com/derrickwheals/downwrite/pull/17'
  - 'https://app.todoist.com/app/task/6hjpXvRGXfW8W75q'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A Markdown document is usually written so that someone else can read it, but the only way out of Downwrite was to hand over the `.md` file itself: no PDF, HTML or Word export and no Print command.

**Outcome:** File ▸ Print…, Export as PDF… and Export as HTML… render the document text to one fixed light page, whatever theme the window is in. Word (`.docx`) export was deferred and is not part of it.

**Watch:** known gaps in the first slice: Print and PDF are paginated by WebKit's print engine, which never repeats a table's `<thead>` on later pages and keeps a heading with the next block only when both fit on one page. Fixing either would take Downwrite's own page layout. Related: DW-002, DW-003 and DW-004 (exports should carry pasted images, highlighting and math once they exist).
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:11Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Done** — released in v0.9.3 (2026-10-11), merged in PR #17 on 2026-10-10. Change: `docs/changes/2026-10-10-export-and-print/` in the downwrite repo. Added to the board after the fact when the backlog moved to stage sections.

---

author: Derrick Wheals
created: 2026-11-28T01:28:51Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjpXvRGXfW8W75q. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81b1b65cda3119f58583. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
