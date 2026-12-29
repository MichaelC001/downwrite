---
id: DW-023
title: 'Release test step can hit its 10 minute cap'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels:
  - risk
dependencies: []
references:
  - 'DW-016 plan (Risks, and "Also noted, outside this change"), docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/plan.md'
  - 'https://app.todoist.com/app/task/6hmJ5V7CGqGwPfrq'
type: spike
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The Release workflow's "Run tests" step has `timeout-minutes: 10` and includes compiling the app, not only running the tests. On the two v0.9.6 Release attempts it took 8 min 04 s and 8 min 43 s. A slower runner day would stop the Release on the timeout, with no test message, instead of on a test result, which is the situation DW-016 set out to remove. DW-016 also raised the stall test's wait for the printing step from 120 s to 300 s, which sits inside the same cap, so a hung export on a slow day could end the step on the cap instead of on that test's own message. The test step in `ci.yml` has the same cap (it took 6 min 18 s in CI run 38698903822).

**Outcome:** a slow runner cannot end the Release's test step on the timeout instead of on a test result, and the cap still stops a test stuck in an event-tracking loop.

**Watch:** a workflow decision, not a test change. Options: build in its own step with its own limit and keep the 10 minute cap for the tests, or raise the cap. Keep the Release gate (the tests still run and still stop the job on a real failure). The comment beside the cap says why it exists: a test stuck in an event-tracking loop must not hold the job for 40 minutes. Check the real step times of recent Release and CI runs before choosing a number.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:42Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmJ5V7CGqGwPfrq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81ef9742c1f0b111430a. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
