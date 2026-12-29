---
id: DW-017
title: 'Setext heading starting with # treated as ATX'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'DW-002 review, 2026-10-14 (docs/changes/2026-10-13-paste-and-drop-images/review.md, finding 2)'
  - 'https://app.todoist.com/app/task/6hmGwrgQgjfrX7FH'
type: bug
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`MarkdownAnalyzer.heading` treats any heading whose first non-blank character is `#` as an ATX heading. In CommonMark an ATX heading is one to six `#` followed by a space, a tab or the end of the line, so `#work #meeting` over `---`, `#1 priority` over `===` and `####### seven` over `---` are setext headings. From reading the code (not tried in the app): the analyzer marks the leading `#` as a heading marker, which is hidden while the caret is elsewhere, marks only the first line as the heading, and leaves the underline as plain body. The title cleanup in the same function (`^\s*#{1,6}\s*`) strips leading hashes that have no space after them, so the table of contents may show the wrong title too.

**Outcome:** a setext heading whose text starts with `#` is styled as a setext heading: the `#` is ordinary text, the underline is dimmed as an underline, and the table of contents and folding use the right lines.

**Watch:** the fix belongs in `DownwriteCore` with analyzer tests (the three examples above, plus `#\t`, an empty `#` heading and a real ATX heading above `---`, which is a rule). DW-002 already fixed the same guess in `ImagePlacement.headingEnd`, so pasting an image there is right; only the analyzer is left.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:37Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrgQgjfrX7FH. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81f98b1df489c64bd651. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
