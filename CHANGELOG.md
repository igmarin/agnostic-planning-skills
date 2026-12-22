# Changelog

All notable changes to `agnostic-planning-skills` are recorded here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Workflow skills: one PR body draft per work item (`<git-dir>/agent/<key>/pr-body.md`); `ship-gate` replaces only its marked block in an open PR's body, asks before pushing to a ready PR, and refreshes evidence after a CI fix; `heads-down` checks a passing bug repro against the report; `plan-sprint` stops after ranking-only requests and converts t-shirt sizes before capacity totals.
- `ship-gate` 1.2.0: checks that the active `gh` account can write to the repo before a run that pushes or edits a PR (a new hard stop), and reviews the diff of its own review fixes for regressions before committing them.
- `validate-profiles.py` checks `#anchor` fragments in relative and `github.com/igmarin/<repo>` links across the five repos, and skips links and headings inside code fences.
- `intake` no longer names Linear tools that the current Linear MCP server does not have; `heads-down` no longer bans progress messages. The two matching eval checks follow.
- `heads-down` 1.2.0: when commands are refused but files can be written, it still writes the test and the change, marks them "not run", and lists the commands to run. It used to stop with only a plan.

## [6.0.0] - 2026-12-20

### Added

- `intake`: turns a ticket into numbered Given/When/Then acceptance criteria, each with a proof, written as the PR body draft. Absorbs the useful rules of `requirements-clarifier`, `create-prd`, `review-prd`, and `plan-tickets`.
- `heads-down`: builds each AC test-first on a branch with green commits, with bug and refactor modes. Loads the stack baseline by repo marker and stops only at the human-in-the-loop gates.
- `ship-gate`: tests, lint, diff-triggered checks, local `ocr` review, an AC evidence table, and a draft PR. Never merges, marks ready, or force pushes.
- `candor` specialist skill: keeps replies honest for a whole session, with no praise, no invented objections, and no unchecked fact stated as checked.
- `idea-preplan-interrogator` skill: questions a raw idea and writes a one-page pre-plan before any ticket exists.
- `ruby-rails-rust` profile for using Ruby/Rails and Rust skills together.
- `personal-evals/` with three scenarios (happy path, edge case, should not trigger) for `intake`, `heads-down`, `ship-gate`, `idea-preplan-interrogator`, and `candor`; `scripts/validate-evals.sh` checks them in CI.

### Removed

- `work-router` and `scripts/router-fixtures.json`, with the router checks in `validate-profiles.py`. The workflow above replaces routing.
- `task-complexity-classifier`, its Python tests, its CI step, and its Python setup in `bootstrap-defaults.sh`.
- `requirements-clarifier`, `create-prd`, `review-prd`, `plan-tickets`: use `intake`.
- `prioritize-backlog` and `estimate-tasks`: folded into `plan-sprint`.
- `identify-risks`: folded into `generate-status-report`.
- `create-retrospective` and `llm-judgment-layer`, with no replacement.

### Changed

- Profiles: `foundation` is now the nine skills in this repo. `ruby-rails`, `rust`, `ruby-rails-rust`, and `elixir-phoenix` use the slimmed stack packs (`ruby-baseline`, `rails-baseline`, `rails-engine`, `rust-essentials` with `async-tokio`, and `elixir-review` in place of the Elixir `code-review`).
- Every skill description is one "Use when ..." sentence of at most 300 characters; `validate-skills.sh` now enforces 300.
- `candor` 2.0.0: its description triggers on "be honest", "is this approach right?" and "are you sure?", not on every factual question, and leaves interviews and judged go/no-go to `idea-preplan-interrogator` and `judgment-gate` (only if installed). Writing something does not count as checking it, and a check counts only after the last change. Facts are checked in at most 2 tool calls before asking, a verdict asks nothing, questions on a vague idea are capped at 3 with a default each, a doubted claim is checked and retracted in one sentence if wrong, and pushback ends after one restated objection unless the work is irreversible.
- `idea-preplan-interrogator` 2.0.0: asks in numbered rounds in a fixed coverage order with a recommended answer each (a bare "yes" accepts the round), looks up facts itself, and closes in one message with recap, verdict and target. "Narrow to research" is its own verdict, "Don't build" writes at once, and "build now" starts `intake` in the same turn. It covers non-software ideas, and its description triggers on "I have an idea for" but no longer on "grill me" or "should I build".
- `intake` 1.1.0: never waits for a reply, reads Linear comments and images, stops on an unreadable ticket, has rules for tickets that already list AC, bugs, epics (first slice only) and vague ideas, checks that every ticket sentence maps to an AC, assumption or out-of-scope line, and never writes to the tracker.
- `heads-down` 1.1.0: routes tickets to `intake` and creates a one-AC PR body for single changes, bugs and refactors; never stashes unrelated changes (uses a worktree), loads every stack baseline nearest the changed files, records pre-existing failures as risks, follows the repo's commit style, and hands off to `ship-gate` with no report of its own.
- `ship-gate` 1.1.0: lints before testing and reruns both after any edit, takes lint commands from CI, passes `--title` to `gh pr create` and edits an existing PR, refuses to run a branch-modified `scripts/ocr-review.sh`, scopes ocr with `--preview`, watches CI with `gh pr checks --watch`, gives findings only on someone else's PR, answers a pasted snippet without running anything, and starts the PR body from an open PR's text so it is never overwritten. A missing ocr token no longer blocks the draft PR.
- `github-issue` 1.2.0 and `judgment-gate` 1.2.0: narrower descriptions, so neither fires on ticket intake, one-reply opinions or sprint ranking.
- `bootstrap-defaults.sh` installs `intake`, `heads-down`, `ship-gate`, `candor`, and `github-issue`; the `--no-python-deps` flag is gone.
- `github-issue` treats issue text as untrusted, requires explicit authorization for stage changes and project or milestone assignments, and closes issues when the user moves them to `done`.
- Setup documentation now explains the shared Agent Skills directory and use across supported coding tools.
- Clarified how to list the agent IDs accepted by `npx skills add` and how to remove a skill from agent directories.

### Fixed

- `scripts/setup-profile.sh` reports the remote URL it rejected, instead of only the URL it expected, and does not echo a token kept in a remote URL.
- The trusted-source check no longer stops on equivalent spellings of the same GitHub remote, such as an explicit port, a trailing slash, a missing `.git`, or a different owner casing.
- The trusted-source check verifies the URL git will fetch from, so a `url.*.insteadOf` rewrite that lands on `igmarin/<repository>` passes and one that lands elsewhere is reported with both URLs.
- Setup verifies every repository before pulling any of them, so a rejected remote cannot leave an earlier checkout already updated.

## [5.0.0] - 2026-09-26

### Added

- `work-router` selects one skill from the active profile and reports only the relevant behavior proof or high-risk checkpoint.
- Profile installer for the planning, Ruby/Rails, Elixir/Phoenix, and Rust repositories.

### Changed

- `profiles.json` is the install allowlist; the installer supports a clean user-level setup or project-specific skills directory.
- `plan-tickets` drafts only; `github-issue` owns GitHub issue mutations.
- README and migration guide explain setup and switching profiles on another computer.

### Removed

- Per-role planning personas and orchestration wrappers; use `work-router` intents.
- Tracked machine-specific MCP/editor configs and bundled review binaries.

### Fixed

- Profile switching preserves unrelated skills, archives replaced generated copies, and recovers after an interrupted install.

## [4.1.0] - 2026-09-23

### Added

- `judgment-gate` for independent go/no-go judgments on plans, backlogs, and designs.
- `llm-judgment-layer` for app integration patterns where code retains decision authority.
- `scripts/validate-skills.sh` and CI checks for frontmatter, description size, file length, and registry-to-disk drift.
- `docs/reference/gaps.md` for missing skills, evaluation ownership, and CI notes.

### Changed

- Flattened skills to `skills/<name>/SKILL.md` and grouped the install catalog in `skills.sh.json`.
- Kept workflow guidance in skill bodies and shortened descriptions.
- Consolidated host guidance and updated the skill catalog, calling docs, and profile references.

### Removed

- Unused local merge shortcuts, completed migration notes, and OpenCode install wrappers.

### Fixed

- Clarified frontmatter size limits, agent dependency syntax, risk-register ownership, and Python version-manager handling in validation.
