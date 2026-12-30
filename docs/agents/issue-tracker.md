# Issue tracker: Backlog.md

Issues, specs and tickets for this repo are Backlog.md tasks with `DW-###` ids. Use the `backlog` CLI for every change; never edit files under `backlog/` by hand. GitHub hosts the code and pull requests only.

Run `backlog agent-instructions` for the workflow and `backlog <command> --help` for flags. If this file and the CLI disagree, the CLI is right.

## Conventions

- **Search first**: `backlog search "query"`
- **Create**: `backlog task create 'Title' --type <type> -d $'Why\n\nMore' --ac 'Criterion'`. Repeat `--ac` for each one-line criterion. Single-quote text that contains backticks.
- **Read**: `backlog task view DW-123` (`--json` for scripts); this includes comments, questions and dependencies.
- **List**: `backlog task list --exclude-status Done`, with `--labels`, `--type`, `--status`, `--parent` or `--ready`. Plain output stops at 50 items; use `--json` or `--skip` for more.
- **Sub-issue**: pass `-p DW-123` when creating the child.
- **Blocking**: `--dep DW-123` when creating, or `backlog task edit DW-124 --add-dep DW-123`.
- **Comment**: `backlog task edit DW-123 --comment "..." --author @name`
- **Labels**: `--add-label` / `--remove-label`. Plain `--label` replaces the whole list. Labels need no setup.
- **Claim**: `backlog task edit DW-123 -s "In Progress" -a @name`. If the task is already assigned, stop and check with the user.
- **Close as finished**: follow `backlog agent-instructions task-finalization`: verify and check each criterion, add `--final-summary`, then `-s Done`.
- **Close as not planned**: comment with the reason, then `backlog task archive DW-123`.

Task changes are ordinary file changes in the current checkout. Commit them only when the user asks for a commit.

## Pull requests as a triage surface

**PRs as a request surface: no.** _(Set to `yes` if this repo treats external PRs as feature requests; `/triage` reads this flag.)_

## When a skill says "publish to the issue tracker"

Create a Backlog.md task. A spec is one task with the spec as its description; its tickets are child tasks (`-p`), created blockers first and linked with `--dep`. Put acceptance criteria in `--ac`, not in the description.

## When a skill says "fetch the relevant ticket"

Run `backlog task view <id>`. A bare number means the `DW-` task with that number, padded to three digits.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a task with **child** tasks as tickets.

- **Map**: a task labelled `wayfinder:map`, with the Notes / Decisions-so-far / Fog body as its description.
- **Child ticket**: created with `-p <map>`, labelled `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`), with the question as its description.
- **Blocking**: task dependencies, as above. A ticket is unblocked when every dependency is Done.
- **Frontier**: `backlog task list --parent <map> --ready --unassigned`; first in list order wins.
- **Claim**: as above, before any other work.
- **Resolve**: add the answer as a comment and as `--final-summary`, set `-s Done`, then add a pointer (gist + task id) to the map's Decisions-so-far.
- **Rule out of scope**: archive the ticket, remove it from any task that depends on it, and note it under the map's Out of scope.
- **Update the map**: `-d` replaces the whole description, so read it first and pass its `Revision:` value with `--revision`.
