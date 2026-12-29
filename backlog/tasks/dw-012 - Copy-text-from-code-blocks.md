---
id: DW-012
title: 'Copy text from code blocks'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-012--copy-text-from-code-blocks'
  - 'docs/changes/2026-10-11-copy-text-from-code-blocks/'
  - 'https://github.com/derrickwheals/downwrite/pull/20'
  - 'https://app.todoist.com/app/task/6hjpXvQWWHjvRXgH'
type: enhancement
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Code blocks are the part of a document people most often want to lift out whole (a shell command, a config snippet, a README example), but copying one meant dragging a selection exactly from the first character to the last, and hidden fence lines could come along.

**Outcome:** a small copy button at the top right of each code block's card puts exactly the code on the clipboard as plain text, with no edit, undo entry or edited mark. Edit ▸ Copy Code Block (⇧⌘C) and a VoiceOver action do the same for the block the selection touches.

**Watch:** known gaps in the first slice: a first line long enough to reach the card's right edge loses its last 30 pt or so behind the button; ⌘C of a selection still copies the hidden fence lines; a fence inside a `>` quote or on a list-marker line shows its fences (existing behaviour). Related: DW-001, DW-003 and DW-011.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:12Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Done** — released in v0.9.4 (2026-10-11), merged in PR #20 on 2026-10-11. Change: `docs/changes/2026-10-11-copy-text-from-code-blocks/` in the downwrite repo. Added to the board after the fact when the backlog moved to stage sections.

---

author: Derrick Wheals
created: 2026-11-28T01:28:51Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjpXvQWWHjvRXgH. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81429615c59748014ef8. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
