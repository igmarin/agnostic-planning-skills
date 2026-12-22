---
name: heads-down
type: atomic
license: MIT
description: >
  Use when told "go" or "heads-down" right after AC were written here
  or with a PR body draft for this branch (on the default branch, the only
  one), or asked for one change, bug fix or refactor with no ticket, built
  test-first; not for questions, tickets (intake), reviews or red CI (ship-gate).
metadata:
  version: 1.2.0
  user-invocable: "true"
  output: A branch with one green commit per AC and the Proof column filled in the PR body draft
---
# Heads-down

Build each AC test-first on a branch, then run `ship-gate`. Ask no questions outside the Stops below.

## Start

1. **Route.** A question gets an answer only: cite the file:line you read, offer no build, then stop. A ticket link or ID, or more than one behavior with no AC: run `intake` first.
2. **Which work.** `<body>` is `<git-dir>/agent/<key>/pr-body.md`, where `<git-dir>` is `git rev-parse --git-dir` and `<key>` follows `intake`'s rule (lowercase ticket ID, else the branch slug or a short slug of the request). A named ticket or a new request: its own key. A bare "go" or "heads-down": the key of the AC written earlier in this conversation; else the current branch's key (the folder under `<git-dir>/agent/` named after the branch minus `<type>/`, or after that name's leading ticket ID, compared in lowercase); else, on the default branch, the only draft. Several drafts and no way to tell: list them, ask which, and stop.
3. **Branch.** Already on a branch for this ticket or slug: stay. Otherwise `git fetch origin` and `git switch -c <type>/<key>-<slug> origin/<base>`, where `<base>` is the default branch (`gh repo view --json defaultBranchRef --jq .defaultBranchRef.name`). `<type>` is `feat`, `fix`, `refactor` or `chore`; `<slug>` is lowercase kebab-case; with no ticket, the branch is `<type>/<key>`, so the key from step 2 and its draft stay paired. Uncommitted changes that are not for this work: never stash, reset or discard them; create the branch with `git worktree add`, work only in that worktree, and copy the `<key>/` folder, if any, into its `<git-dir>/agent/`. From here on, `<git-dir>` and `<body>` are the worktree's.
4. **PR body.** No `<body>`: create it from `intake`'s PR body template, with a Summary naming the branch and one AC:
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

6. **Before the first edit.** Run the tests for the code you will change, once. Failures now are pre-existing: add a `Risk:` line inside `<body>`'s `ship-gate` block and leave them unless an AC needs them. Read `git log --oneline -15` for the commit style.

## Loop, once per AC

1. Write the test where the behavior is observed: the baseline's boundary table, else the highest public entry point. Run it. It must fail because the behavior is missing, not because setup is broken.
   - It passes already. Refactor: expected. Bug: follow the report's own steps. Still wrong: the test misses the bug; fix it to fail, without weakening its assertion. Correct: the bug may be fixed already; keep the test as proof and commit it, mark the AC "already met" with that evidence, and change no app code. Change: keep it as proof and mark the AC "already met".
   - No test can express the AC (docs, config, Markdown): the proof is the repo's check script (for example `scripts/validate-skills.sh`) or a command with its expected output. Run it before and after.
2. Make the smallest change that passes it, and update the callers it breaks.
3. Run that test, then the test files for the changed code and its direct callers. All green, except the pre-existing failures.
4. Lint the changed files with the repo's linter and its autocorrect. Fix what remains.
5. Commit in the repo's style, naming the AC; default `feat(exports): AC2 filter by date`. Refactor: characterization tests get their own commit, and no commit mixes a structural and a behavior change.
6. Put the proof in the AC's Proof cell in `<body>`: the real test file and example name, or the command and its expected result when the proof is a command.

## Stops

- Gates: production data, secrets, deploy, release or `gem push`, force push, history rewrite, a migration that deletes data, anything irreversible. Commit what is green, then stop and ask. Everything else proceeds.
- Blocked: the same error after 3 different fixes. Commit what is green, then stop with the failing command, the assumption that is probably wrong, and one question.
- Unclear draft: more than one draft and no way to tell which (Start step 2). List them, ask which, and stop.
- Out of scope: do not build it. Add one line under "Suggested follow-ups" in `<body>`.

## Commands refused

When the shell, `git` or the test runner is denied but you can still write files, deliver the code anyway. This is not a Stop. Do not reach the refused command another way.

1. Skip only the steps that need the refused command. With no branch or worktree possible, edit in the current checkout: only the files the AC needs, never one that holds uncommitted changes for other work.
2. For each AC, write the test first, then the smallest change. Create or update `<body>` as usual, with "not run" in each Proof cell after the test name.
3. Do not run `ship-gate`: nothing is proven yet. Reply in at most 8 lines: files changed, each AC as "written, not run", pre-existing failures you were told about, the refused command, then the commands to run in order (branch, tests, lint, one commit per AC, `ship-gate`). No narration and no other options.

## Hand-off

When every AC has a passing proof, run `ship-gate`; its final message is the report. If the user asked for no PR, stop with at most 5 lines: branch, AC status, skipped, risk.
