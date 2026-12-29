---
id: DW-018
title: 'Image paste splits inline code and emphasis'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'DW-002 review, 2026-10-14 (docs/changes/2026-10-13-paste-and-drop-images/review.md, finding 3, left open)'
  - 'https://app.todoist.com/app/task/6hmGwrjPG57C8JHq'
type: enhancement
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Pasting or dropping an image puts it in a paragraph of its own, which splits the paragraph at the caret. A caret strictly inside a link, an image or a callout's `[!TYPE]` marker is refused for that reason, but one inside inline code or emphasis is not, so the span is cut in two. With the caret between npm and install in "Run `npm install` now", the image lands between the two words and both backticks show as literal text. Undo restores it.

**Outcome:** an image is never inserted in the middle of an inline code span or emphasis.

**Watch:** a decision first: refuse the place like links and images (the paste then behaves as it did before DW-002) or move the insertion to the end of the span. The spec (R11) says the paragraph splits at the caret, so this changes an approved requirement. The code is `ImagePlacement.edit` in `Sources/DownwriteCore/ImageInsertion.swift`, next to the `strictlyInside` check; the spans are in `analysis.spans`. Cover bold, italic, strikethrough and highlight as well as code.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:37Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrjPG57C8JHq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d8164821bc7022b9f38bf. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
