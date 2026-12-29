---
id: DW-024
title: 'Editor view jumps while typing'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/changes/2026-10-18-editor-view-jumps-while-typing/'
  - 'claude/ecstatic-brown-ca43xe'
  - 'https://github.com/derrickwheals/downwrite/pull/25'
  - 'https://app.todoist.com/app/task/6hmwmVCQwjF47Qpq'
priority: high
type: bug
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Potentially due to scroll bar hiding and showing
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:15Z

---

*Migrated from Todoist — posted 2026-10-17 by the agent*

**Intent drafted for DW-024** (draft, awaiting your decision)

Change: `docs/changes/2026-10-18-editor-view-jumps-while-typing/intent.md` in the downwrite repo. Track: bug.

Typing makes the editor view jump; the lead on the card is the scroll bar hiding and showing. From the code: a legacy scroller takes ~17 pt from the text column once the document outgrows the window, so the column may re-flow as the document crosses the window height. Not reproduced or measured yet. Open questions: what exactly jumps and when, which "Show scroll bars" setting, and whether the release build does it too.

---

author: Derrick Wheals
created: 2026-11-28T01:28:54Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Refined** — from the maintainer while the intent was in draft: the text only jumps in a longer document (when the scroll bars are visible), when hitting Space after a word, and it is more noticeable typing at the end of a long document than near the top of one.

From reading the code (not checked): the scroller-width idea fits less well, since in a long document the scroller is already there. Every keystroke re-analyses and restyles the whole document and repositions the overlays, and the layout manager uses non-contiguous layout (estimated heights below the laid-out text), which would fit "worse at the end". Why Space in particular is unknown. Intent revised in `docs/changes/2026-10-18-editor-view-jumps-while-typing/intent.md`, still a draft.

---

author: Derrick Wheals
created: 2026-11-28T01:29:46Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Refined** — from the maintainer, on v0.9.6: it is a brief flash with the text about one line lower that then returns to its original position, not a lasting scroll. The scroll bars only show while typing ("Automatically based on mouse or trackpad"); "Always" made no difference. Spell check is off. It happens in the source view as well.

From reading the code (not checked): this weakens the scroll bar as the cause (the bars are more likely a symptom of the view moving) and rules out anything specific to the formatted editor. Both views run `reanalyze` → `restyleAll` on every keystroke, and `styleAll` / `styleSource` each call `setAttributes` over the whole text storage, so the layout of the whole document is invalidated each time; with non-contiguous layout that fits a brief re-estimate that settles. Also worth checking: macOS inline predictive text, which the editor does not set. Why Space is unknown. Intent revised, still a draft.

---

author: Derrick Wheals
created: 2026-11-28T01:30:03Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Refined** — from the maintainer: inline predictive text is on and turning it off changes nothing. Only Space does it, and every Space (several in a row each flash). It only needs the document to be taller than the window so scroll bars are needed: a taller window stops it. Plain text alone does it.

From reading the code (not checked): nothing in the app treats a typed space specially, and the whole-document restyle runs on every key, so it cannot explain Space alone. The cause may be in AppKit (the dev Mac runs a pre-release macOS 27). Next useful check: does TextEdit or another app flash the same way with a long document? Intent revised, still a draft.

---

author: Derrick Wheals
created: 2026-11-28T01:30:20Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Refined** — from the maintainer: TextEdit (plain text, long document, short window) does not flash on Space, and its vertical scroll bar appears only when scrolling. In Downwrite the scroll bar appears every time a character is typed. Which release introduced it is unknown; no dependence on document length noticed beyond needing scroll bars.

From reading the code (not checked): so it is Downwrite, not a plain macOS regression (though TextEdit may be TextKit 2 and Downwrite is TextKit 1). The scroll bar showing on every character means the view's geometry changes on every key. Leads: the whole-storage `setAttributes` restyle on every edit (non-contiguous layout then re-estimates heights), and the SwiftUI binding round trip (`updateNSView`) that TextEdit does not have. Intent revised, still a draft.

---

author: Derrick Wheals
created: 2026-11-28T01:30:38Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Intent accepted for DW-024**

Change: `docs/changes/2026-10-18-editor-view-jumps-while-typing/intent.md` in the downwrite repo, committed on main as `intent(2026-10-18-editor-view-jumps-while-typing): accept`. Track: bug, so the next stage is plan (no spec).

Open questions carried to the plan: which release introduced it, whether every key moves the view (with Space the only one big enough to see), and whether a bare TextKit 1 text view flashes on Space.

---

author: Derrick Wheals
created: 2026-11-28T01:30:54Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Plan drafted for DW-024** (draft, awaiting your approval; the file is not committed yet)

Change: `docs/changes/2026-10-18-editor-view-jumps-while-typing/plan.md` in the downwrite repo. Track: bug.

Reproduced in the test harness (not yet in the real app): every keystroke, Space included, in both views, restyles the whole document with `setAttributes` over the whole storage. That throws away the layout, the text view's height drops by about 1,000 pt and the scroll position is clamped, then both recover, all inside the keystroke. It only bites near the end of a long document. Proposed fix: the restyle writes only the attribute runs that changed (a plain-text keystroke writes none). Why only Space is visible is not explained, so the plan needs a hand check on your Mac with the real overlay scroller.

---

author: Derrick Wheals
created: 2026-11-28T01:31:06Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

**Plan approved for DW-024**

Change: `docs/changes/2026-10-18-editor-view-jumps-while-typing/plan.md` in the downwrite repo, committed on main as `plan(2026-10-18-editor-view-jumps-while-typing): approve`. Track: bug.

Next stage: build (`/ai-sdlc:build 2026-10-18-editor-view-jumps-while-typing`), which moves the card to Build. The build is not finished without your hand check on a real build with the overlay scroller.

---

author: Derrick Wheals
created: 2026-11-28T01:31:22Z

---

*Migrated from Todoist — posted 2026-10-18 by the agent*

Build paused at plan Decision 2 (branch claude/ecstatic-brown-ca43xe). The restyle fix (StyleDiff) stops each keystroke from invalidating the whole document: the shift in the test harness fell from hundreds/thousands of points to about one line. A one-line height dip (24.7 pt) and a two-line scroll on the first key remain, and a diagnostic shows AppKit's own insertion under non-contiguous layout produces them, with no Downwrite code running. Only contiguous layout removed it in the harness. That option was set aside in the plan, so it needs a decision from you. Numbers are in plan.md Deviations.

---

author: Derrick Wheals
created: 2026-11-28T01:31:33Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

Plan amended (approved 2026-10-22): keep the restyle fix and also turn non-contiguous layout off. Probe: no shift in plain text, no extra cost per keystroke, about 0.3 s of runner CPU once when first reaching the end of a 180 KB file. A 7.8 pt shift at the end of a long Markdown document is being investigated next.

---

author: Derrick Wheals
created: 2026-11-28T01:31:41Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

Build: CI green on claude/ecstatic-brown-ca43xe (run 39710894360): 1,349 tests pass, and the real-app e2e passes, including the new typing step (8e): view still and only the typed character written, in both views. All 3 mutation checks were caught. Waiting on the maintainer's hand check (step 8) before the review stage.

---

author: Derrick Wheals
created: 2026-11-28T01:31:47Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

Build done: the maintainer's hand check passed with no flash (2026-10-22), and CI is green on claude/ecstatic-brown-ca43xe. plan.md is marked done. Next stage: review, when the maintainer asks.

---

author: Derrick Wheals
created: 2026-11-28T01:31:54Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**In review for DW-024**

PR: https://github.com/derrickwheals/downwrite/pull/25

Change: `docs/changes/2026-10-18-editor-view-jumps-while-typing/review.md` in the downwrite repo. Track: bug.

A fresh-context review found 2 Important issues, both in the tests (a cost test whose baseline could not fail; a source-view e2e step that could type into the formatted editor), both fixed, and 3 nits (1 left open: duplicated excursion logic). CI is green on `c8fcdd6` (1,349 tests, e2e ALL CHECKS PASSED). One thing for you: the diff roughly doubles the restyle cost per keystroke, though a keystroke is still cheaper than before the change. Awaiting your merge.

Session: `4b5fa0b7-c384-4af2-9896-e3e74aa132d5`

---

author: Derrick Wheals
created: 2026-11-28T01:32:01Z

---

*Migrated from Todoist — posted 2026-10-22 by the agent*

**Done** — merged 2026-10-22 as PR #25 (https://github.com/derrickwheals/downwrite/pull/25), merge commit `99bd3b4`. No release tag yet.

Session: `4b5fa0b7-c384-4af2-9896-e3e74aa132d5`

---

author: Derrick Wheals
created: 2026-11-28T01:32:04Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hmwmVCQwjF47Qpq. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d81249ce2fcfc320c2ae4. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
