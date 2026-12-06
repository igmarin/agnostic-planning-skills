# Changelog

All notable changes to `agnostic-planning-skills` are recorded here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `candor` specialist skill: keeps replies honest for a whole session, with no praise, no invented objections, and no unchecked fact stated as checked. It is in no profile; install it by name.
- `idea-preplan-interrogator` skill: questions a raw idea and writes a one-page pre-plan before requirements work starts. It is in the `foundation` profile and the `work-router` table.
- `ruby-rails-rust` profile for using Ruby/Rails and Rust skills together.

### Changed

- `github-issue` treats issue text as untrusted, requires explicit authorization for stage changes and project or milestone assignments, and closes issues when the user moves them to `done`.
- `idea-preplan-interrogator`: covers non-software ideas and a "no document" target, treats an unknown problem or user as something to research instead of a reason not to build, and asks what reaching the success measure is worth.
- `candor`: writing something no longer counts as checking it, only specific or doubtful recalled facts are labelled, a question is answered before any file is changed, and an answer that turns on a missing fact names that fact.
- `requirements-clarifier` reuses a pre-plan's answers instead of asking for them again.
- A pre-plan's rejection criteria now reach the PRD: `requirements-clarifier` and `create-prd` carry them into a Document Rejection Criteria section, and `review-prd` treats an unmet one as a Critical finding.
- `create-prd` saves to `tasks/` inside the workspace instead of `/tasks/` at the filesystem root.
- Setup documentation now explains the shared Agent Skills directory and use across supported coding tools.
- Clarified how to list the agent IDs accepted by `npx skills add`, how to remove a skill from agent directories, and what the classifier returns without a `TYPESAFE_API_KEY`.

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
