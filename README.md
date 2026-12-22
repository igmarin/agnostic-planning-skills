# Agnostic Planning Skills

Language-independent skills for developers who use a coding agent (Claude Code, Codex, Cursor, Cline and others): a workflow that takes a ticket to a draft pull request you review, plus planning skills.

```sh
npx skills add igmarin/agnostic-planning-skills -g --skill '*' -a claude-code codex -y
```

That installs this repo's skills only. For a profile with the language packs, use [Install](#install) instead: the two methods are alternatives.

Three skills form the workflow: `intake`, `heads-down` and `ship-gate`. Four help with planning. Two are specialists: `candor` keeps replies honest and `judgment-gate` runs independent go/no-go judgments. Each skill is one `skills/<name>/SKILL.md`. The agent reads only the short `description` until a request matches, then loads the rest. Language rules live in separate packs; [profiles.json](profiles.json) decides which packs install together with this repo's skills.

## Workflow

```mermaid
flowchart TD
  req["Request"] --> kind{"Request type"}
  kind -- "question" --> ans["Answer only, no files"]
  kind -- "raw idea" --> ipi["idea-preplan-interrogator"]
  ipi -- "build now" --> intake
  kind -- "ticket, or several behaviors" --> intake["intake: AC1..ACn in pr-body.md"]
  kind -- "one change, bug or refactor" --> hd
  intake --> hd["heads-down: one test-first commit per AC"]
  hd --> sg["ship-gate: lint, tests, diff checks, review, evidence"]
  kind -- "review, PR comments, red CI" --> sg
  sg --> pr["Draft PR"]
  pr --> you["You review and merge"]
  intake -. "hard stop" .-> stop["Stop and ask you"]
  hd -. "gate or hard stop" .-> stop
  sg -. "gate or hard stop" .-> stop
```

1. `intake` reads the ticket and its comments, then the code it touches, and writes `AC1..ACn`: one Given/When/Then behavior each, with a proof (a spec example, or a command and its expected result). It asks at most 3 questions, each with the default it takes, and does not wait for the answers. It never writes to the tracker.
2. `heads-down` creates a `<type>/<key>-<slug>` branch (`<type>/<key>` with no ticket) and loads the stack baseline nearest the changed files, if installed: `rails-baseline` (plus `rails-engine` for an engine), `ruby-baseline`, `rust-essentials` or `elixir-essentials`. For each AC it writes a failing test, makes it pass, lints and commits. With no ticket it writes a one-AC draft itself, in change, bug or refactor mode.
3. `ship-gate` runs lint, then tests (the full suite has a 10-minute limit), loads `review-migration`, `security-check` or `implement-background-job` when the diff calls for them, runs a local `ocr` review, fills in the Evidence column, pushes, opens a draft PR and watches CI once.

### The PR body draft

Each work item has one draft: `<git-dir>/agent/<key>/pr-body.md`. `<git-dir>` is the output of `git rev-parse --git-dir`, so the draft works in worktrees and is never committed. `<key>` is the ticket ID in lowercase kebab-case (`proj-12`; GitHub issue #88 is `gh-88`), or the branch slug when there is no ticket.

`intake` writes the draft, `heads-down` fills the Proof column, and `ship-gate` adds evidence and check results. `ship-gate` owns only the text between `<!-- ship-gate:start -->` and `<!-- ship-gate:end -->`. On an existing PR it replaces that block and keeps the rest of the body as written.

### Done

`ship-gate` finishes when:

- every AC has evidence from this run, or is marked "not met" in the table and the final message after one more `heads-down` loop;
- lint and tests ran after the last edit;
- the local review ran, or the first risk line reads `ocr not run: <reason>`;
- the draft PR is open and CI was watched once.

Its final message starts with the PR link, then `n/n AC with evidence`, one line each for lint, tests and review, and the skipped/risk line. The agent never merges, never runs `gh pr ready` and never force pushes.

### Stops

Gates where the agent commits what is green, then stops and asks: production data, secrets, deploy, release or `gem push`, force push, history rewrite, a migration that deletes data, and anything else irreversible. The draft PR is the last gate.

Hard stops, where the agent cannot go on:

| Stop | Skill |
|---|---|
| The ticket cannot be read (no tool, no auth, not found) | `intake` |
| One AC cannot be written without inventing behavior; it suggests `idea-preplan-interrogator` | `intake` |
| The same error after 3 different fixes | `heads-down` |
| More than one PR body draft and no way to tell which | `heads-down` |
| A ready (non-draft) PR you did not ask it to update; it asks once before pushing | `ship-gate` |
| The active `gh` account cannot write to the repo, and the run needs to push or edit a PR | `ship-gate` |
| A second CI failure | `ship-gate` |

Two things are not a stop:

- Unclear AC: `intake` records the defaults it took under Assumptions and keeps going.
- Refused commands: `heads-down` still writes the test and the change, marks them "not run", and lists the commands to run.

## Using the skills

Describe the task; the agent picks the skill whose description matches.

| You say | What runs |
|---|---|
| "What does PROJ-123 ask for?" | An answer in chat, no files |
| "Take PROJ-123." | `intake`, then `heads-down`, then `ship-gate` |
| "Fix this bug: exports time out over 10k rows." | `heads-down` in bug mode, then `ship-gate` |
| "Ship it." or "Address these PR comments." | `ship-gate` |
| "I have an idea for an export marketplace. Poke holes in it." | `idea-preplan-interrogator` |
| "Rank this backlog with RICE and plan the sprint." | `plan-sprint` |
| "Write this week's status update, with risks." | `generate-status-report` |
| "Create those as GitHub issues in the Exports milestone." | `github-issue` |
| "Go/no-go on this plan, with independent judges." | `judgment-gate` |
| "Be honest: is this approach right?" | `candor` |

To force a skill, name it: "Use `plan-sprint` on this backlog."

## Skills

| Skill | Group | What it does |
|---|---|---|
| `intake` | Workflow | Turns a ticket into numbered Given/When/Then AC, each with a proof, in the PR body draft. |
| `heads-down` | Workflow | Builds each AC test-first on a branch, one green commit per AC. Bug and refactor modes. |
| `ship-gate` | Workflow | Lint, tests, diff-triggered checks, local review and AC evidence, then a draft PR. Reviews PRs and fixes review comments or red CI on your own PR. |
| `idea-preplan-interrogator` | Planning | Questions a raw idea in rounds and writes `tasks/preplan-<slug>.md` with a verdict: proceed, narrow, narrow to research, or don't build. |
| `plan-sprint` | Planning | Ranks a backlog (RICE, MoSCoW, value vs. effort, WSJF), then picks tickets, sets one goal and plans to at most 80% of capacity. |
| `generate-status-report` | Planning | Status updates and risk registers. Unknown progress is "needs update"; every risk cites its evidence. |
| `github-issue` | Planning | Creates, updates, closes or moves GitHub issues, only when you ask for that action. |
| `candor` | Specialist | Once loaded, stays on for the session: a position with its reason, the strongest real objection, no praise, and no fact stated as checked unless it was. |
| `judgment-gate` | Specialist | Splits a go/no-go or ranking into narrow questions for independent judges, at most two rounds. You make the final call. |

## Profiles

A profile is the set of skills installed together: this repo's skills plus the language packs for your stacks. Each stack profile extends `foundation`; `ruby-rails-rust` extends `ruby-rails`. No profile combines Elixir with another stack.

```mermaid
flowchart TD
  foundation["foundation: this repo's skills"]
  rr["ruby-rails: adds ruby-core-skills and rails-agent-skills"]
  rrr["ruby-rails-rust: adds rust-core-skills"]
  rust["rust: adds rust-core-skills"]
  ex["elixir-phoenix: adds elixir-phoenix-skills"]
  foundation --> rr --> rrr
  foundation --> rust
  foundation --> ex
```

| Profile | Skills | Use it for |
|---|---|---|
| `foundation` | 9 | Workflow and planning only |
| `ruby-rails` | 22 | Ruby and Rails ([ruby-core-skills](https://github.com/igmarin/ruby-core-skills), [rails-agent-skills](https://github.com/igmarin/rails-agent-skills)) |
| `rust` | 11 | Rust ([rust-core-skills](https://github.com/igmarin/rust-core-skills)) |
| `elixir-phoenix` | 43 | Elixir and Phoenix ([elixir-phoenix-skills](https://github.com/igmarin/elixir-phoenix-skills)) |
| `ruby-rails-rust` | 24 | Ruby, Rails and Rust on one machine |

Counts include inherited skills. The skill names for each profile are in [profiles.json](profiles.json).

## Install

With a profile (clones or updates all five repos as siblings of this checkout, then copies the profile into `~/.agents/skills`):

```sh
git clone https://github.com/igmarin/agnostic-planning-skills.git
cd agnostic-planning-skills
bash scripts/setup-profile.sh ruby-rails
bash scripts/link-claude-skills.sh   # Claude Code only: it reads ~/.claude/skills
```

To update, run `setup-profile.sh` and `link-claude-skills.sh` again from the existing checkout; pass another profile name to switch. Setup stops before changing anything if a checkout has uncommitted work.

Without cloning, use `npx skills` as in the command at the top. `-a` takes agent IDs separated by spaces; replace `'*'` with a name to install one skill. Add a language pack the same way, for example `npx skills add igmarin/rails-agent-skills -g --skill '*' -a claude-code -y`. `npx skills update -g` refreshes installed skills; it adds skills that a repo gained later only with `--discover`.

To move from `npx skills` to a profile: the profile installer stops on any skill folder it did not install. Remove those first with `npx skills remove -g <skill names> -y`, or run `python3 scripts/install-profile.py <profile> --backup-conflicts` to move them to a backup folder.

[docs/profile-migration.md](docs/profile-migration.md) covers what setup checks, a second computer, project-level installs, personal defaults, and removing skills an agent still lists.

## Repository layout

```text
skills/<name>/SKILL.md   one skill, with optional references/ or assets/ next to it
profiles.json            skills each profile installs, across the five repos
directory.json           this repo's skill registry (name -> SKILL.md path)
skills.sh.json           the Workflow, Planning and Specialists groups, for installers
personal-evals/          trigger and behavior scenarios for five of the skills
scripts/                 setup, install, Claude Code linking, local ocr review, validators
docs/                    install and profile guide
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the checks to run. Skills removed in 6.0.0 (`work-router`, `create-prd`, `prioritize-backlog` and others) are listed with their replacements in [CHANGELOG.md](CHANGELOG.md). The persona skills removed in 5.0.0 (`product-owner`, `project-manager`, `tech-lead`, `delivery-lead`) have no replacement: describe the task. For a PRD, `idea-preplan-interrogator` writes a prompt to paste into a fresh session.

## License

[MIT](LICENSE)
