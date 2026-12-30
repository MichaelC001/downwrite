# Triage Labels

The skills use five canonical triage roles. Each is a Backlog.md task label here.

| Label in mattpocock/skills | Label in our tracker | Meaning |
| --- | --- | --- |
| `needs-triage` | `needs-triage` | Maintainer needs to evaluate this issue |
| `needs-info` | `needs-info` | Waiting on reporter for more information |
| `ready-for-agent` | `ready-for-agent` | Fully specified, ready for an AFK agent |
| `ready-for-human` | `ready-for-human` | Requires human implementation |
| `wontfix` | `wontfix` | Will not be actioned; also archive the task |

When a skill mentions a role, use the matching label from this table. A task carries at most one, so remove the old label when adding a new one.

The category roles `bug` and `enhancement` are the task's `--type`, not labels. Keep a more specific existing type (`feature`, `chore`, `docs`, `spike`).

These labels are separate from status (`To Do`, `In Progress`, `Done`). `backlog task list --ready` means "not blocked", not `ready-for-agent`.
