---
name: heads-down
type: atomic
license: MIT
description: >
  Use when acceptance criteria exist and the user says go or heads-down, gives
  a ticket with clear AC, reports a bug to fix, or asks for a refactor, and the
  agent should build it test-first to green commits without stopping to ask.
metadata:
  version: 1.0.0
  user-invocable: "true"
  output: A branch with small green commits and an AC-to-test map
---
# Heads-down

Build the AC on a branch, one test-first loop per AC, without narration. Then hand off to `ship-gate`.

## Start

1. **Branch.** `git switch -c <type>/<ticket>-<slug>` from the up-to-date base. `<type>` is `feat`, `fix`, `refactor`, or `chore`. Without a ticket ID, use the slug alone. If you are already on a feature branch for this work, stay on it.
2. **AC.** Use the AC in `<git-dir>/agent/pr-body.md` (from `intake`; `<git-dir>` is `git rev-parse --git-dir`) only if its Summary names this ticket or branch; otherwise the file is from earlier work, so start a new one. Without that file, take the AC from the ticket. If there are none and the request has more than one behavior, run `intake` first.
3. **Stack baseline.** Load the one that matches the repo root, if installed:

| Marker | Skill |
|---|---|
| `Gemfile.lock` lists `railties`, or `Gemfile` or a `*.gemspec` names `rails` or `railties` (Rails app or engine) | `rails-baseline`; add `rails-engine` when a `*.gemspec` depends on `rails` or `railties` |
| `Gemfile` or `*.gemspec` without Rails | `ruby-baseline` |
| `Cargo.toml` | `rust-essentials` |
| `mix.exs` | `elixir-essentials` |

The repo's own config (`.rubocop.yml`, `.standard.yml`, `clippy.toml`, `.credo.exs`, AGENTS.md) beats any skill.

4. **Search order** for neighbors and callers: codegraph if the repo has `.codegraph/`, then xerj, then grep.

## Loop, once per AC

1. Write a failing test at the right boundary (the baseline names it). Run it and see it fail for the expected reason.
2. Make the smallest change that passes it. Update callers and neighbors the change breaks.
3. Run the test, then the tests near the change. Green before moving on.
4. Lint only the changed files and fix what it reports.
5. Commit with a message that names the AC: `feat(exports): AC2 filter by date`.

## Modes

- **Bug mode** (input is a bug report): the first test reproduces the bug and fails. Fix only after you have seen it fail. Add the AC "Given <repro>, then <correct behavior>".
- **Refactor mode**: first add characterization tests that pin the current behavior and pass. No behavior change in the same commit as a structural change.

## Rules

- No questions and no progress messages during the loop. One report at the end.
- Stop only for these gates: production data, secrets, deploy, release or `gem push`, force push, history rewrite, a migration that deletes data, or any other irreversible action. Everything else is reversible: proceed.
- Never widen scope. Anything found out of scope goes under "Follow-ups" in the PR body.
- Blocked: after 3 different failed fixes for the same error, stop. Report the failing command, the assumption that is probably wrong, and one question.

## Hand-off

When every AC has a green test, record the AC-to-test map in the PR body draft and run `ship-gate`.
