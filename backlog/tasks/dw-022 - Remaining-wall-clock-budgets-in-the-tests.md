---
id: DW-022
title: 'Remaining wall-clock budgets in the tests'
status: To Do
assignee: []
created_date: '2026-11-28T01:26:50Z'
labels: []
dependencies: []
references:
  - 'DW-016 build and review (docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/, PR #24)'
  - 'https://app.todoist.com/app/task/6hmJ5V8GmqMWcjvq'
type: chore
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
DW-016 replaced the wall-clock budgets in the two performance tests that failed on the slow macOS runner (Assemble, Styler) with a ratio against a baseline measured in the same run, in the thread's CPU time. Other tests still assert absolute seconds and can fail the same way on a slow runner. Found while building DW-016: `FoldTests.testTenThousandLinesAndFiveHundredRegionsStayFast` failed with 50 busy loops competing for the CPU (Unfold All took 2.25 s against its 2 s limit). The same kind of check is at `FoldTests.swift:1043-1051` (0.5 s and 2 s), `AnalyzerTests.swift:680, 693, 708` (4 s each), `TextDiffTests.swift:71` (1 s), `FoldingTests.swift:652` (0.5 s, next to a ratio check), `DocumentOutputTests.swift:655` (5 s for "it did not wait for the stuck renderer") and `StylerTests.swift:217` (10 s for the initial style, kept on purpose in DW-016). None of them was among the failures that prompted DW-016.

**Outcome:** no test that CI runs asserts an absolute wall-clock time; each compares against a baseline measured in the same run (or counts work), so a slow runner gives the same result as a fast one, and each still fails when the code gets meaningfully slower.

**Watch:** don't just raise the numbers. Use the pattern in CLAUDE.md (thread CPU time through `cpuSeconds`, a ratio, an absolute CPU-time budget only when `CI` is unset, and a `TIMING:` line), and reproduce a failure first with 50 busy loops competing for the CPU. `DocumentOutputTests:655` bounds how long something waits for a stuck renderer, which is a timeout rather than a performance budget, so it may need a different fix (a more generous limit). The Core tests in the list also run on Linux. Decide which are worth converting: some may be fine as they are.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:27:40Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmJ5V8GmqMWcjvq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d8185822ce73881f33643. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
