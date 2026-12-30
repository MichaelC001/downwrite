---
id: DW-046
title: Give the self-test walkthroughs one shared stage
status: To Do
assignee: []
created_date: '2026-12-30T01:02:46Z'
labels:
  - architecture
dependencies: []
references:
  - Sources/Downwrite/SelfTest.swift
  - Sources/Downwrite/SelfTestFold.swift
  - Sources/Downwrite/SelfTestCallout.swift
  - Sources/Downwrite/SelfTestCodeCopy.swift
  - Sources/Downwrite/SelfTestImagePaste.swift
priority: medium
type: chore
workflow_history:
  - at: '2026-12-30T01:02:47Z'
    status: To Do
    author: Claude
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The real-app self-test is seven `SelfTest*.swift` files, 2,214 lines. Most walkthroughs repeat the same setup: write a file, revert the document, activate the app, size the window, make it key and wait. `settle` is defined in four files (0.4 s in three, 0.3 s in the fold one) and `shot` in three, so a timing fix has to be made in several places.

The self-test also writes the person's real preferences (`theme`, `lightTheme`, `darkTheme` and others) and the code read in the review does not put them back. CLAUDE.md records this as a known hazard.

**Watch:** keep it inside the app; sharing it with the unit tests would need a new target. Some waits differ on purpose. The order of the steps matters, because a step can depend on the theme or settings an earlier one left. Restoring preferences does not isolate a copy of the app that is running at the same time.

From the architecture review of 2026-12-30 (commit af20cd9), made by reading the code and history; nothing was built or run. Line numbers are as of that commit. Strength in the review: **Worth exploring**.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Opening a document in the front window, settling, sending events and taking screenshots are defined once and used by every walkthrough
- [ ] #2 The preferences the self-test changes have their original values again after a run, including a run with failed checks
- [ ] #3 The self-test reports the same checks as before
- [ ] #4 A full self-test run passes
<!-- AC:END -->
