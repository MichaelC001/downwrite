---
id: DW-040
title: 'Automatic updates to the latest release'
status: To Do
assignee: []
created_date: '2026-12-05T06:55:18Z'
labels: []
dependencies: []
references:
  - 'user request, 2026-12-05'
priority: medium
type: feature
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
## Problem

People who install Downwrite from the DMG stay on that version until they notice a new release on GitHub and reinstall it by hand. Fixes and features don't reach them.

## Outcome

People running Downwrite get the latest release without having to go looking for it.

## Context from the repo

- Releases are built by `.github/workflows/release.yml` (tag → DMG on GitHub Releases).
- Developer ID signing and notarisation only run when the secrets are set; otherwise the build is ad-hoc signed. A secure updater needs a stable signature (and its own update signing key), so this may depend on signing every release.
- CLAUDE.md: keep the app light, no new dependency without a strong reason; dependencies must be GPL-3.0-compatible.

## Options to weigh at intent

- **Sparkle** (MIT, the macOS standard): background check, download, verify (EdDSA), install and relaunch. Needs an appcast feed and a signing key in the release workflow. Adds a dependency.
- **Notify only**: check the GitHub Releases API, tell the person a new version exists and link to the download. No new dependency, no install step, but not truly automatic.
- **Homebrew cask** (`brew upgrade`): no app code; only reaches people who install through Homebrew.
- **Mac App Store**: updates come free, but sandboxing and review are a much larger change.

## Open questions

- Fully automatic install, or ask first? Settings toggle (check automatically / download automatically)?
- Privacy: an update check is a network call from an app that makes none today. Needs an opt-in or a clear setting, and should send nothing but the version.
- Unsaved documents during install-and-relaunch.
- Pre-release / beta channel or stable only?
<!-- SECTION:DESCRIPTION:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: Claude
created: 2026-12-29T22:22:59Z

---

**Migrated** — from Notion page https://app.notion.com/p/42d0dbce3d3d81f1921fec0e5f469809. Sub-pages and attachments, if any, remain there.

Session: `9031dc44-bc1e-4fa6-924a-a1d08495caca`

---
<!-- COMMENTS:END -->
