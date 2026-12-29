---
id: DW-038
title: 'Release workflow test step can show green on failure'
status: Done
assignee: []
created_date: '2026-11-28T03:34:05Z'
labels: []
dependencies: []
references:
  - 'docs/backlog-items/Post-release-cleanup.md, item 1'
  - 'https://github.com/derrickwheals/downwrite/pull/13'
type: chore
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The release workflow's Run tests step piped `swift test` through `tail`, so it showed green even when tests failed; only CI on main actually checked them.

**Outcome:** Failing tests fail the release (and CI) build.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T03:34:31Z

---

**Done** — shipped in PR #13 (merged 2026-10-09), first in v0.9.1. Added after the fact from docs/backlog-items/.

Session: `5db4bb30-ef82-4b40-8cec-15ad8d1af23c`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81b8aad3d7cd8d77dadf. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
