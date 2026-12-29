---
id: DW-029
title: 'Render inline HTML in the editor'
status: Done
assignee: []
created_date: '2026-11-28T03:34:05Z'
labels: []
dependencies: []
references:
  - 'docs/backlog-items/Render-inline-html-in-editor.md'
  - 'https://github.com/derrickwheals/downwrite/pull/14'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
In the formatted view the editor should render HTML placed inline in the document, starting from a short plan of which tags to support and what is safe to render.

**Outcome:** Top-level HTML blocks render as sandboxed cards under their collapsed source; `<kbd> ** * <u> <s> <mark> <code> <sub> <sup> <a href>` render in-flow with their tags hidden until the caret touches them.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T03:34:24Z

---

**Done** — shipped in PR #14 (merged 2026-10-09), first released in v0.9.1. Added after the fact from docs/backlog-items/.

Session: `5db4bb30-ef82-4b40-8cec-15ad8d1af23c`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d813a8cf5f3adf4c0486c. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
