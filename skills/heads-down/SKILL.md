---
name: heads-down
type: atomic
license: MIT
description: >
  Use when the user says "go" or "heads-down" on written acceptance criteria,
  or asks for one behavior change, bug fix or refactor with no ticket, to build
  test-first to green commits without asking; not for questions, ticket links
  or IDs (intake), or reviews, PR comments or red CI (ship-gate).
metadata:
  version: 1.1.0
  user-invocable: "true"
  output: A branch with one green commit per AC and the Proof column filled in the PR body draft
---
# Heads-down

Build each AC test-first on a branch, then run `ship-gate`. No questions and no progress messages.

## Start

1. **Route.** A question gets an answer only; stop. A ticket link or ID, or more than one behavior with no AC: run `intake` first.
2. **Which work.** `<body>` is `<git-dir>/agent/pr-body.md`, where `<git-dir>` is `git rev-parse --git-dir`. It counts only if its Summary names this ticket or branch. A bare "go" or "heads-down" with no new request: the work is the ticket the body's Summary names.
3. **Branch.** Already on a branch for this ticket or slug: stay. Otherwise `git fetch origin` and `git switch -c <type>/<ticket>-<slug> origin/<base>`, where `<base>` is the default branch (`gh repo view --json defaultBranchRef --jq .defaultBranchRef.name`). `<type>` is `feat`, `fix`, `refactor` or `chore`; `<ticket>` and `<slug>` are lowercase kebab-case; with no ticket, use the slug alone. Uncommitted changes that are not for this work: never stash, reset or discard them; create the branch with `git worktree add`, work only in that worktree, and copy a `<body>` that counts into its `<git-dir>/agent/`. From here on, `<git-dir>` and `<body>` are the worktree's.
4. **PR body.** No `<body>` that counts: create it from `intake`'s PR body template, with a Summary naming the branch and one AC:
   - Change: the behavior asked for. If the request reads two ways, take the one the code supports and record it under Assumptions.
   - Bug: "Given <repro>, when <action>, then <correct behavior>".
   - Refactor: "Behavior unchanged; characterization tests pass before and after".
5. **Stack baseline.** For each area you will change, use the marker nearest those files and load every matching row, if installed. The repo's own config (`.rubocop.yml`, `.standard.yml`, `clippy.toml`, `.credo.exs`, AGENTS.md) beats any baseline.

| Marker | Load |
|---|---|
| `railties` in `Gemfile.lock`, or `rails`/`railties` in `Gemfile` or a `*.gemspec` | `rails-baseline`; add `rails-engine` when a `*.gemspec` depends on `rails` or `railties`, or `lib/**/railtie.rb` exists |
| `Gemfile` or `*.gemspec` with no Rails, and `.rb` or `.gemspec` files change | `ruby-baseline` |
| `Cargo.toml` at any depth the diff touches | `rust-essentials` |
| `mix.exs` | `elixir-essentials` |

6. **Before the first edit.** Run the tests for the code you will change, once. Failures now are pre-existing: add a `Risk:` line to `<body>` and leave them unless an AC needs them. Read `git log --oneline -15` for the commit style.

## Loop, once per AC

1. Write the test where the behavior is observed: the baseline's boundary table, else the highest public entry point. Run it. It must fail because the behavior is missing, not because setup is broken.
   - It passes already. Refactor: expected. Bug: the reproduction is wrong; fix the test. Change: keep it as proof and mark the AC "already met".
   - No test can express the AC (docs, config, Markdown): the proof is the repo's check script (for example `scripts/validate-skills.sh`) or a command with its expected output. Run it before and after.
2. Make the smallest change that passes it, and update the callers it breaks.
3. Run that test, then the test files for the changed code and its direct callers. All green, except the pre-existing failures.
4. Lint the changed files with the repo's linter and its autocorrect. Fix what remains.
5. Commit in the repo's style, naming the AC; default `feat(exports): AC2 filter by date`. Refactor: characterization tests get their own commit, and no commit mixes a structural and a behavior change.
6. Put the real test file and example name in the AC's Proof cell in `<body>`.

## Stops

- Gates: production data, secrets, deploy, release or `gem push`, force push, history rewrite, a migration that deletes data, anything irreversible. Commit what is green, then stop and ask. Everything else proceeds.
- Blocked: the same error after 3 different fixes. Commit what is green, then stop with the failing command, the assumption that is probably wrong, and one question.
- Out of scope: do not build it. Add one line under "Suggested follow-ups" in `<body>`.

## Hand-off

When every AC has a passing proof, run `ship-gate` with no report first; its final message is the only one. If the user asked for no PR, stop with at most 5 lines: branch, AC status, skipped, risk.
