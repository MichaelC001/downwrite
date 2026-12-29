---
id: DW-025
title: 'Table render includes text added immediately after it as if inside the table'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/changes/2026-10-22-table-swallows-following-lines/'
  - 'change/2026-10-22-table-swallows-following-lines'
  - 'https://github.com/derrickwheals/downwrite/pull/26'
  - 'https://app.todoist.com/app/task/6hpvRH25xJr66Xpq'
type: bug
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Sample text:

```markdown
| Column 1 | Column 2 | Column 3 |
| -------- | -------- | -------- |
| | | |
sxasdasdas
sadasd
Ipsum duis elit, eu est. Eu est proident duis elit amet aute cillum. Proident duis elit amet aute cillum. Elit amet aute, cillum irure. Cillum irure lorem enim. Lorem enim sint do excepteur labore veniam nisi. Sint do excepteur, labore veniam.
asdasd
sdfasdas
fsdfsdf
sdfsdfsdf
Duis elit eu est proident duis elit. Eu est proident duis elit amet aute cillum. Proident duis elit amet aute cillum. Elit amet aute, cillum irure. Cillum irure lorem enim. Lorem enim sint do excepteur labore veniam nisi. Sint do excepteur, labore veniam. Labore veniam nisi magna aliqua, sed consectetur. Magna aliqua sed, consectetur ad irure do qui. Consectetur ad irure do qui et minim sit.
```
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:16Z

---

*Migrated from Todoist — posted 2026-10-21 by the user, with an image attachment ("image.png") that remains on the Todoist task*

raw markdown screenshot

---

author: Derrick Wheals
created: 2026-11-28T01:28:55Z

---

*Migrated from Todoist — posted 2026-10-21 by the user, with an image attachment ("image.png") that remains on the Todoist task*

table rendered screenshot

---

author: Derrick Wheals
created: 2026-11-28T01:29:47Z

---

*Migrated from Todoist — posted 2026-10-22 by the user, with a file attachment ("test-doc.md") that remains on the Todoist task*

document to be used to reproduce the bug

---

author: Derrick Wheals
created: 2026-11-28T01:30:04Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Intent drafted for DW-025** (draft, awaiting your decision)

Change: `docs/changes/2026-10-22-table-swallows-following-lines/intent.md` in the downwrite repo. Track: bug.

Text typed straight under a table's last row is drawn as more rows of the grid. This is correct GFM (a table ends only at a blank line), so the intent records your decision to diverge in the editor. Open questions: what counts as a table row, whether print and HTML export follow the same rule, the grid's own editing paths, and tables inside quotes and lists.

Session: `eeba9da1-dca5-44c0-904f-7dc637b3ec4c`

---

author: Derrick Wheals
created: 2026-11-28T01:30:20Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Intent accepted for DW-025**

Change: `docs/changes/2026-10-22-table-swallows-following-lines/intent.md`. Track: bug, so the next stage is the plan (no spec). The four open questions (what counts as a table row, export/print consistency, the grid's own editing paths, tables in quotes and lists) go to the plan.

Session: `eeba9da1-dca5-44c0-904f-7dc637b3ec4c`

---

author: Derrick Wheals
created: 2026-11-28T01:30:39Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Plan drafted for DW-025** (draft, awaiting your approval)

Change: `docs/changes/2026-10-22-table-swallows-following-lines/plan.md` in the downwrite repo. Track: bug. Reproduced in a scratch test: the card's sample gives one table of 5 rows instead of 2.

Approach: one Core recogniser (`TableTails`) finds the first non-row line under each table and re-parses with a blank line inserted there, mapping line numbers back so offsets and the text are untouched. Your answers are recorded as D1 to D4: a row must start with a pipe, export and print follow the editor, editing paths keep their behaviour, and it applies in quotes and lists too. One refinement needs your eye: tables whose delimiter row has no leading pipe keep treating any line with an unescaped pipe as a row, or GFM tables written without outer pipes would lose rows.

Session: `8285904d-54a4-424f-8813-ba8ca2db77d0`

---

author: Derrick Wheals
created: 2026-11-28T01:30:55Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Plan approved for DW-025**

Change: `docs/changes/2026-10-22-table-swallows-following-lines/plan.md`. Row rule agreed: in a table whose delimiter row starts with a pipe a row must start with one; in a table whose delimiter has no leading pipe a row needs at least one unescaped pipe. Next stage is build.

Session: `8285904d-54a4-424f-8813-ba8ca2db77d0`

---

author: Derrick Wheals
created: 2026-11-28T01:31:07Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Build started for DW-025**

Branch: `change/2026-10-22-table-swallows-following-lines` (from main, plan approved 2026-10-22).

Session: `bf769669-c4cc-4641-b00c-0e363dcba842`

---

author: Derrick Wheals
created: 2026-11-28T01:31:22Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Done** — merged as PR #26 (https://github.com/derrickwheals/downwrite/pull/26), merge commit a736213, 2026-10-23. The review found one Important bug, fixed before merge: a text line directly above a table's header made cmark report the range from that line, which lost a valid GFM table; the fix and two tests are in 705089d. Still open from the review: one Nit, the cost of re-parsing on a hostile file of many stacked tables. Release note owed: under a pipe-led table, a pipeless line such as `x | y` is now text, where GFM would call it a row. Not yet in a tagged release, so no `FEATURE-LIST.md` row (a bug fix gets none anyway).

Session: `1b58a167-ec81-4595-8b74-1e633bc34003`

---

author: Derrick Wheals
created: 2026-11-28T01:31:34Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hpvRH25xJr66Xpq. Three attachments remain there: two screenshots ("image.png") and the reproduction document "test-doc.md", on the first three comments above.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81f78dd5f848c9ba0664. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
