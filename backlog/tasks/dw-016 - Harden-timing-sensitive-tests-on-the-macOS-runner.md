---
id: DW-016
title: 'Harden timing-sensitive tests on the macOS runner'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'CI run 38528751167 and Release runs 38335631788 and 38545051773 (GitHub Actions), 2026-10-14'
  - 'docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/'
  - 'change/2026-10-15-harden-timing-sensitive-macos-tests'
  - 'https://github.com/derrickwheals/downwrite/pull/24'
  - 'https://app.todoist.com/app/task/6hmGwrX9g6G74h5H'
type: chore
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Some tests in the macOS suite measure wall-clock time or wait for layout and web views to settle, and fail intermittently on a slow macOS runner. That blocks CI and, worse, the Release workflow: its `swift test` step stops the job on any failure, so a flaky test means no DMG and no release page until someone re-runs the job. The failed runs are the slow ones: the test step took about 350 to 370 s, against about 200 s when green.

Seen so far: `HTMLCardTests.testCardIsMeasuredAgainWhenTheColumnGetsNarrower` ("374.0 → 374.0", the card was not measured again within its 60 s wait; CI on 10 and 13 Oct, the first v0.9.5 Release run and the v0.9.6 Release run); `DocumentAssembleTests.testATwentyThousandLineMegabyteDocumentIsRenderedWellUnderFiveSeconds` (7.3 s against a 5 s budget, v0.9.6 Release run); `DocumentOutputControllerTests.testPreparingALargeDocumentForPDFNeverStallsTheMainThreadForLong` (its main-thread stall budget, in about a dozen failed runs on 10 to 13 Oct); `StylerTests.testLargeDocumentStylesQuickly` (4.3 s against 3 s, once); `FoldTests.testTablesAndDiagramsInsideAFoldAreHiddenReserveNothingAndComeBackInPlace` (a grid at x=62 where the text column implies 54, once, on the DW-002 merge commit; the same code had passed six runs and 20 local runs passed).

**Outcome:** the suite gives the same result on a slow runner as on a fast one, so a Release run is never stopped by a test that measured the machine instead of the code.

**Watch:** keep the Release gate itself; the fix is in the tests. Prefer waiting on a condition with a generous timeout over fixed sleeps, and budgets that compare against a baseline or count work instead of raw seconds. Don't just raise the numbers: the performance tests are there to catch real regressions. The FoldTests failure is different in kind: its layout check polls for 8 s, so the grid stayed misplaced for the whole wait, which looks like a missed reposition after a width change rather than slowness. Look at it separately. Re-running the failed job passed in both v0.9.5 and v0.9.6.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:14Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Intent drafted for DW-016** (draft, awaiting your decision)

Change: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/intent.md` in the downwrite repo. Track: bug.

Five tests fail intermittently on a slow macOS runner and stop the Release job. The outcome is the same result on a slow runner as a fast one, with the performance tests still able to catch real regressions. Open questions: whether the FoldTests misplaced grid (and the HTMLCard re-measure) is a product defect to split off, and what counts as proof with no local reproduction.

---

author: Derrick Wheals
created: 2026-11-28T01:28:54Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Intent accepted for DW-016**

Change: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/intent.md`. Track: bug, so the next stage is plan (no spec). The three open questions carry forward to the plan: whether the FoldTests and HTMLCardTests failures are product defects to split off, and what counts as proof without a local reproduction.

---

author: Derrick Wheals
created: 2026-11-28T01:29:45Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Plan drafted for DW-016** (draft, awaiting your approval)

Change: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/plan.md` in the downwrite repo (uncommitted until you approve). Track: bug.

The two performance tests (Assemble, Styler) failed locally with 50 busy loops, with the CI numbers (8.03 s vs 5 s; 3.38 s vs 3 s), so they get a same-run baseline: thread CPU time and a ratio. The Fold failure (x=62 vs 54) is exactly the 17 pt legacy scroller appearing late; HTMLCard is not slowness but its cause is unproven. Both layout tests get a pinned column and geometry in their failure messages, plus a dedicated scroller test. The stall test was already fixed on 13 Oct, so only its 120 s print wait changes. No app code changes.

Decisions for you: whether Fold stays here (recommended) or splits off, the HTMLCard stop-and-ask point, relative checks being blind to a uniform CI slowdown, and two small ci.yml changes. Also noted outside scope: the Release 'Run tests' step took 8m04s and 8m43s against its 10 minute cap.

---

author: Derrick Wheals
created: 2026-11-28T01:30:03Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Plan approved for DW-016**

Change: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/plan.md`, approved 2026-10-15 and committed on main. Next stage: build (`/ai-sdlc:build 2026-10-15-harden-timing-sensitive-macos-tests`). The card moves to Build when that stage starts.

---

author: Derrick Wheals
created: 2026-11-28T01:30:19Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Build started for DW-016**

Branch: `change/2026-10-15-harden-timing-sensitive-macos-tests`, from main at 9eb7d50. Plan: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/plan.md` (status in-progress once the first commit lands).

---

author: Derrick Wheals
created: 2026-11-28T01:30:38Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Build done for DW-016** (plan status: done, verifier: pass; awaiting your go-ahead for review)

Branch: `change/2026-10-15-harden-timing-sensitive-macos-tests` (12 commits, `Sources/` and `release.yml` untouched). Origin has the branch up to step 9; the last two commits are local until review pushes.

Proof: full `swift test` 1,330 cases pass; Core 761/761 in the Linux image; `ci-local.sh --no-e2e` all green; under 50 busy loops the Assemble, Styler, Fold, HTMLCard and scroller tests pass (layout tests 30/30) and the stall test passes with CI=1. On the real runner (CI run 38698903822): all green, and 0 of 25 repeat runs failed.

For you to know: (1) the plan's mutation M3 (remove `scheduleReposition()` from `setFrameSize`) fails no test, because the layout-completion callback repositions too; I checked the layout tests with mutations that really leave a grid or card in the old column instead (they fail, HTMLCard with `381.0 → 381.0`). So the cause of the Fold and HTMLCard CI failures is still not proven. (2) Other wall-clock budgets remain and one failed under load: `FoldTests.testTenThousandLinesAndFiveHundredRegionsStayFast` (Unfold All 2.25 s vs 2.0 s), plus `AnalyzerTests`, `TextDiffTests` and `DocumentOutputTests:655`; not touched, could be a follow-up card. (3) The 300 s stall-test wait sits inside the 10 minute test-step cap.

---

author: Derrick Wheals
created: 2026-11-28T01:30:53Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Review done for DW-016** (fresh-context reviewer, no Important findings, 3 Nits left open; awaiting your go-ahead to push and open the PR)

Change: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/review.md` in the downwrite repo, reviewed at b5a42c7. The Nits: `TIMING:` lines are printed with `print()` (block-buffered into test.log, could splice or be lost on a crash; not seen in the 13 lines of CI run 38698903822), the HTMLCard width precondition checks what the line above just set, and the Assemble test's name still says "WellUnderFiveSeconds" though CI enforces a ratio. No code changed in review. Three CLAUDE.md lines are proposed in review.md, not added.

Note: the card moved Build to Review after the reviewer had been launched, not before as the backlog rules say.

---

author: Derrick Wheals
created: 2026-11-28T01:31:05Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**In review for DW-016**

PR: https://github.com/derrickwheals/downwrite/pull/24 (branch `change/2026-10-15-harden-timing-sensitive-macos-tests`). Review: `docs/changes/2026-10-15-harden-timing-sensitive-macos-tests/review.md`, no Important findings, 3 Nits open. The card moves to Done when you tell me it has merged.

---

author: Derrick Wheals
created: 2026-11-28T01:31:21Z

---

*Migrated from Todoist — posted 2026-10-15 by the agent*

**Done** — merged 2026-10-15 as PR #24 (https://github.com/derrickwheals/downwrite/pull/24, merge commit b29a64c). Not in a tagged release yet (latest tag is v0.9.6, 2026-10-14). Review left 3 Nits open, listed in the PR and in `review.md`; follow-ups suggested there: the remaining wall-clock budgets (`FoldTests.testTenThousandLinesAndFiveHundredRegionsStayFast` and others) and the Release workflow's 10 minute cap on the test step.

---

author: Derrick Wheals
created: 2026-11-28T01:31:33Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmGwrX9g6G74h5H. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81639be1e56401acd475. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
