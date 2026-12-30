# Domain Docs

How the engineering skills should use this repo's domain documentation. This is a single-context repo.

## Before exploring, read these

- **`GLOSSARY.md`** at the repo root.
- **Project decisions (ADRs)** that touch the area: `backlog decision list`, `backlog search "topic" --type decision`, `backlog decision view decision-1`.
- **Architecture rules** in `CLAUDE.md`, which hold the design constraints recorded so far.

If the glossary or decisions don't exist yet, **proceed silently**. `/domain-modeling` creates them when terms or decisions are resolved.

## Recording an ADR

ADRs are Backlog.md decisions. Where a skill says to write `docs/adr/NNNN-slug.md`, run `backlog decision create "Title" --context "Why" --decision "Choice"` instead. Mark one accepted only after the maintainer approves it. A choice that affects a single task goes in that task's questions and answers.

## Use the glossary's vocabulary

When your output names a domain concept, use the term as defined in `GLOSSARY.md`. If the concept is missing, either you are inventing language the project doesn't use (reconsider) or there is a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing decision, say so rather than silently overriding it:

> _Contradicts decision-7 (title), but worth reopening because…_
