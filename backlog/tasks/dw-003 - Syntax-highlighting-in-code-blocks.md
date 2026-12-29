---
id: DW-003
title: 'Syntax highlighting in code blocks'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-003--syntax-highlighting-in-code-blocks'
  - 'https://app.todoist.com/app/task/6hjfjGxrHHghQ9QH'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Colour fenced code by language. The fence language is already parsed, and imported VS Code themes already carry `tokenColors` scopes.

**Watch:** the "keep the app light" rule. Choose between a hand-written tokenizer in `DownwriteCore` for a short language list, or a bundled highlighter such as highlight.js (licence entry + output must map onto TextKit attributes). Every built-in palette needs token colours that keep to the `ThemeCatalogTests` legibility floors. Same bundled-library decision as DW-004; don't run them in parallel.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:32Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjfjGxrHHghQ9QH. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d814ca294ec1ceabfab29. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
