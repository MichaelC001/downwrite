---
id: DW-002
title: 'Paste and drop images'
status: Done
assignee: []
created_date: '2026-11-28T01:26:01Z'
labels: []
dependencies: []
references:
  - 'docs/ROADMAP.md#dw-002--paste-and-drop-images'
  - 'docs/changes/2026-10-13-paste-and-drop-images/'
  - 'change/2026-10-13-paste-and-drop-images'
  - 'https://github.com/derrickwheals/downwrite/pull/23'
  - 'https://app.todoist.com/app/task/6hjfjGvqJXxhJqrH'
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Pasting a screenshot or dragging a photo into a document should save the image (normally to an assets folder next to the document) and insert the Markdown link. Today images preview inline but must be saved and typed in by hand.

**Watch:** untitled documents have no folder (ask to save first, or hold the image temporarily); file naming and collisions; TIFF/HEIC → PNG/JPEG conversion; very large images.
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Derrick Wheals
created: 2026-11-28T01:28:14Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Intent drafted for DW-002** (draft, awaiting your decision)

Change: `docs/changes/2026-10-13-paste-and-drop-images/intent.md` in the downwrite repo. Track: feature.

Pasting an image (screenshot, copied image) or dropping an image file saves it next to the document and inserts a relative Markdown image link, so it previews inline like a hand-typed one. Ten open questions carry forward to the spec: untitled documents, where images go, naming and collisions, dropped files, formats and conversion, very large images (preview caps at 8 MB), mixed text-and-image pasteboards, where it applies (code blocks, table cells, source view), undo and clean-up, and failure feedback.

---

author: Derrick Wheals
created: 2026-11-28T01:28:53Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Intent accepted for DW-002**

Change: `docs/changes/2026-10-13-paste-and-drop-images/intent.md` (branch `docs/dw-002-paste-and-drop-images-intent`, committed, not pushed). Track: feature, so the next stage is the spec: `/ai-sdlc:spec 2026-10-13-paste-and-drop-images`. The ten open questions carry forward to it.

---

author: Derrick Wheals
created: 2026-11-28T01:29:45Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Spec approved for DW-002**

Change: `docs/changes/2026-10-13-paste-and-drop-images/spec.md` in the downwrite repo (branch `docs/dw-002-paste-and-drop-images-intent`, commit 5cfeece, not pushed). Track: feature. Approved 2026-10-14; 25 numbered requirements (R1–R25). The spec was written and approved in one session, so there was no separate "drafted" update.

A pasted image or dropped image files are saved to `assets/` next to a saved document and inserted as a relative link in their own paragraph, so they preview. An untitled document is offered a save first; an image over the 8 MB preview cap is scaled down with a notice; GPS and other metadata are kept (the person's decision, recorded in the spec's Flags). The next stage is the plan: `/ai-sdlc:plan 2026-10-13-paste-and-drop-images`.

---

author: Derrick Wheals
created: 2026-11-28T01:30:02Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Plan drafted for DW-002** (draft, awaiting your decision)

Change: `docs/changes/2026-10-13-paste-and-drop-images/plan.md` in the downwrite repo (branch `docs/dw-002-paste-and-drop-images-intent`, uncommitted until approved). Track: feature.

Core first (`ImageInsertion.swift`: image-or-text rule, names, relative percent-encoded link, shrink schedule, placement edit), tested on Linux against the spec's pinned table. Then the app: `ImageIntake.swift` (ImageIO, exclusive atomic write), `EditorImages.swift` (queue, save-first sheet, insertion at a remembered position mapped through edits), and the paste and drag hooks in `EditorTextView`. 16 steps, requirement coverage R1 to R25, and eight small decisions (P1 to P8) the spec left open, for your approval; the main one is that a position that becomes a refused context while the files are being written inserts nothing and says so.

---

author: Derrick Wheals
created: 2026-11-28T01:30:18Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Plan approved for DW-002**

Change: `docs/changes/2026-10-13-paste-and-drop-images/plan.md` in the downwrite repo (branch `docs/dw-002-paste-and-drop-images-intent`, commit 9053abf, not pushed). Approved 2026-10-14, including decisions P1 to P8. The next stage is the build: `/ai-sdlc:build 2026-10-13-paste-and-drop-images`, on branch `change/2026-10-13-paste-and-drop-images`.

---

author: Derrick Wheals
created: 2026-11-28T01:30:37Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Build started for DW-002**

Branch: `change/2026-10-13-paste-and-drop-images` (cut from `docs/dw-002-paste-and-drop-images-intent`, which holds the approved intent, spec and plan and is not merged yet). Change: `docs/changes/2026-10-13-paste-and-drop-images/plan.md`, status in-progress. Step 1 of 16 done (format sniffing and limits in `DownwriteCore`).

---

author: Derrick Wheals
created: 2026-11-28T01:30:53Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Build finished for DW-002** (plan stays in-progress: by-hand checks owed)

Branch `change/2026-10-13-paste-and-drop-images` (cut from `docs/dw-002-paste-and-drop-images-intent`, which holds the intent, spec and plan and is not merged). Steps 1 to 16 are committed; the build record is at the end of `docs/changes/2026-10-13-paste-and-drop-images/plan.md`.

Proof: Core on Linux 759/0; macOS suite 563/0; app packaged; real-app step 33/33 from an isolated copy (the only e2e failures are three environmental ones caused by the imported themes). Independent verifier: PASS; its edge-case findings are fixed and listed in the plan. Owed by hand: Photos and Safari drags (the real file-promise receive), Save… in the untitled sheet, drag autoscroll, VoiceOver, and the rest of the list under *Proof*.

Next: `/ai-sdlc:review 2026-10-13-paste-and-drop-images`. Separate finding (not part of DW-002): after a reload through `revert`, the NSDocument did not reliably record the next edit (details in the plan, step 14); worth its own backlog item.

---

author: Derrick Wheals
created: 2026-11-28T01:31:05Z

---

*Migrated from Todoist — posted 2026-10-13 by the agent*

**Found by hand and fixed for DW-002**

The by-hand checks passed except one: a document moved together with its `assets/` folder showed "Image not found". Cause: a preview card was not re-rendered when the document's folder changed or arrived late (SwiftUI hands the editor the file's URL after the view is made). Fixed on branch `change/2026-10-13-paste-and-drop-images` (card identity now includes the folder; the coordinator re-syncs cards when its URL changes), with three reproducing tests; full suites green (macOS 566, Core 759). The real-app confirmation is still owed; details in the plan's Deviations.

---

author: Derrick Wheals
created: 2026-11-28T01:31:20Z

---

*Migrated from Todoist — posted 2026-10-14 by the agent*

**In review for DW-002**

PR: https://github.com/derrickwheals/downwrite/pull/23 (branch `change/2026-10-13-paste-and-drop-images`). Review record: `docs/changes/2026-10-13-paste-and-drop-images/review.md` in the downwrite repo.

A fresh-context review found 2 Important issues, both fixed with tests: a reload from disk skipped the tracking of a paste still being made, and a `#tag` line over `---` was taken for an ATX heading. 3 nits: 2 fixed, 1 open (a caret inside inline code or emphasis splits the span). Two lines were added to CLAUDE.md's "Things Claude gets wrong here". Core tests 761/761 on Linux; macOS 568 app tests green. The real-app step is not fully green in the environment it ran in (seven SwiftUI-focus checks fail on the unfixed commit too), so `reproven` is blank until it has passed in full; CI will show. Your decision: merge, or run the real-app step from a desktop session first.

---

author: Derrick Wheals
created: 2026-11-28T01:31:32Z

---

*Migrated from Todoist — posted 2026-10-14 by the agent*

**Correction for DW-002**

My "In review" comment said the failing real-app checks (⌘/, Keep on Top, fold commands) were environmental. That was wrong: a control run of `main` built and run the same way passes all of them, so the branch breaks them (they also failed in a `scripts/ci-local.sh` run on 3115cec). Cause not yet known; investigating. Do not merge PR #23 until it is found.

---

author: Derrick Wheals
created: 2026-11-28T01:31:41Z

---

*Migrated from Todoist — posted 2026-10-14 by the agent*

**Update for DW-002: the correction above overreached**

I said the branch broke the real-app focus checks and asked for no merge until a cause was found. More runs show otherwise: `main` fails the same seven SwiftUI-focus checks in 1 of 3 local runs, and CI's full real-app step is green on the PR head (3115cec: `ALL CHECKS PASSED`, 1329 tests, no failing check). The two extra failures in a `scripts/ci-local.sh` run ("editor palette follows light/dark") depend on the themes saved in the real preferences. `review.md` and the PR description are updated, `reproven` is set to 3115cec, and the card stays in Review. No blocker left from my side; merging PR #23 is your call. After the merge, say so and I will set `merged:` in the intent and move the card to Done.

---

author: Derrick Wheals
created: 2026-11-28T01:31:46Z

---

*Migrated from Todoist — posted 2026-10-14 by the agent*

**Done** — merged 2026-10-14 as PR #23 (https://github.com/derrickwheals/downwrite/pull/23), merge commit ba51935 on main. Not yet in a tagged release, so the `FEATURE-LIST.md` row is still owed once the tag exists. Review record: `docs/changes/2026-10-13-paste-and-drop-images/review.md`; one nit left open (a caret inside inline code or emphasis splits that span when an image is inserted).

---

author: Derrick Wheals
created: 2026-11-28T01:31:54Z

---

*Migrated from Todoist — posted 2026-10-14 by the agent*

**Released in v0.9.6** — https://github.com/derrickwheals/downwrite/releases/tag/v0.9.6 (tagged and released 2026-10-14; the first Release run failed its test step on two timing-sensitive tests unrelated to this item, and the re-run succeeded). The `FEATURE-LIST.md` row is added on local main, not yet pushed.

---

author: Derrick Wheals
created: 2026-11-28T01:32:00Z

---

**Migrated** — from Todoist task https://app.todoist.com/app/task/6hjfjGvqJXxhJqrH. Attachments, if any, remain there.

Session: `b763f42f-3b9e-4a4a-978d-aed7e57a01b0`

---

author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/4260dbce3d3d8155a184f135633efb41. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
