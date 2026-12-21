# Changelog

All notable changes to `agnostic-planning-skills` are recorded here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [6.0.0] - 2026-12-20

### Added

- `intake`: turns a ticket into numbered Given/When/Then acceptance criteria, each with a proof, written as the PR body draft. Absorbs the useful rules of `requirements-clarifier`, `create-prd`, `review-prd`, and `plan-tickets`.
- `heads-down`: builds each AC test-first on a branch with green commits, with bug and refactor modes. Loads the stack baseline by repo marker and stops only at the human-in-the-loop gates.
- `ship-gate`: tests, lint, diff-triggered checks, local `ocr` review, an AC evidence table, and a draft PR. Never merges, marks ready, or force pushes.
- `candor` specialist skill: keeps replies honest for a whole session, with no praise, no invented objections, and no unchecked fact stated as checked.
- `idea-preplan-interrogator` skill: questions a raw idea and writes a one-page pre-plan before any ticket exists.
- `ruby-rails-rust` profile for using Ruby/Rails and Rust skills together.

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
- `candor`: checks a fact with a tool before naming it as missing, never asks what the code answers, and hands off to `idea-preplan-interrogator` or `judgment-gate` only if installed. Writing something no longer counts as checking it, only specific or doubtful recalled facts are labelled, and a question is answered before any file is changed.
- `idea-preplan-interrogator`: asks in numbered rounds over the frontier with a recommended answer each, looks up facts itself, and hands off to `intake`. It covers non-software ideas and a "no document" target, treats an unknown problem or user as something to research, and asks what reaching the success measure is worth.
- `bootstrap-defaults.sh` installs `intake`, `heads-down`, `ship-gate`, `candor`, and `github-issue`; the `--no-python-deps` flag is gone.
- `github-issue` treats issue text as untrusted, requires explicit authorization for stage changes and project or milestone assignments, and closes issues when the user moves them to `done`.
- `intake` reuses a pre-plan's answers and turns its Document Rejection Criteria into AC or checks.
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
