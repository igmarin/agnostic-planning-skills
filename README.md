# Agnostic Planning Skills

Instructions that teach a coding agent (Claude Code, Codex, Cursor, Cline and others) how to take a ticket to a draft pull request you can review: acceptance criteria first, then test-first commits, then tests, lint, a local review, and evidence for every criterion.

It also holds a few planning specialists (idea interrogation, sprint planning, status reports, GitHub issues, honest replies, independent judgment) and `profiles.json`, which decides which skills from which repos get installed together.

Each skill is a Markdown file. The agent reads a skill's short description and loads the full instructions only when your request matches. None of these skills depend on a language or framework; the stack packs supply the baseline for each language.

## Workflow

```mermaid
flowchart LR
  req["Request"] --> q{"Kind"}
  q -- "question" --> ans["Answer only"]
  q -- "raw idea" --> ipi["idea-preplan-interrogator"]
  q -- "ticket or build X" --> intake["intake"] --> hd["heads-down"] --> sg["ship-gate"] --> pr["Draft PR for you"]
  q -- "bug report" --> hd
  q -- "review or PR comments" --> sg
```

- `intake` writes `AC1..ACn` (Given/When/Then, each with a proof) into the PR body draft, one per work item: `<git-dir>/agent/<key>/pr-body.md`, keyed by the lowercase ticket ID or the branch slug.
- `heads-down` builds each AC test-first on a branch and commits when green. It loads the stack baseline nearest the changed files, if installed: `rails-baseline`, `ruby-baseline`, `rust-essentials`, or `elixir-essentials`.
- `ship-gate` runs tests, lint, diff-triggered checks, and a local `ocr` review, fills in the AC evidence table, and opens a draft PR. On an existing PR it replaces only its own marked block of the body. It never merges.

The agent stops only at these gates: production data, secrets, deploy, release, force push, history rewrite, data-deleting migrations, and the draft PR you review. It also stops when it cannot go on: an unreadable ticket, a ticket that needs invented behavior, the same error after 3 different fixes, a second CI failure, more than one PR body draft and no way to tell which, or a ready (non-draft) PR you did not ask it to update. Unclear AC are not a stop: `intake` asks at most 3 questions, each with the default it takes, and keeps going.

## Profiles

A profile is a set of skills installed together: the foundation from this repo plus the language packs for the stacks you use. Pick one profile per machine; it stays active until you switch.

```mermaid
flowchart TD
  foundation["<b>foundation</b><br/>workflow + planning skills"]
  rr["<b>ruby-rails</b><br/>+ ruby-core-skills<br/>+ rails-agent-skills"]
  rust["<b>rust</b><br/>+ rust-core-skills"]
  ex["<b>elixir-phoenix</b><br/>+ elixir-phoenix-skills"]
  rrr["<b>ruby-rails-rust</b><br/>ruby-rails + rust-core-skills"]
  foundation --> rr --> rrr
  foundation --> rust
  foundation --> ex
```

| Profile | Use it when you work in |
|---|---|
| `foundation` | No language skills |
| `ruby-rails` | Ruby and Rails ([ruby-core-skills](https://github.com/igmarin/ruby-core-skills), [rails-agent-skills](https://github.com/igmarin/rails-agent-skills)) |
| `rust` | Rust (rust-core-skills) |
| `elixir-phoenix` | Elixir and Phoenix (elixir-phoenix-skills) |
| `ruby-rails-rust` | Both Ruby/Rails and Rust on the same machine |

The exact skill list for each profile is in [profiles.json](profiles.json).

## Install

### Option 1: the setup script (recommended)

Clone this repo into the folder where you keep projects and run the setup script with your profile. It clones or updates all five sibling repos next to this one, then installs the profile into `~/.agents/skills`:

```sh
git clone https://github.com/igmarin/agnostic-planning-skills.git
cd agnostic-planning-skills
bash scripts/setup-profile.sh ruby-rails
```

Run the same command to update, or with another profile name to switch. The script stops before changing anything if a sibling checkout has uncommitted work.

Claude Code reads `~/.claude/skills`, not `~/.agents/skills`. If you use it, link the skills after each setup or switch:

```sh
bash scripts/link-claude-skills.sh
```

It replaces dangling links, but never overwrites your own copy of a skill or a working link to somewhere else; for those it tells you how to switch.

### Option 2: `npx skills`, without cloning

```sh
npx skills add igmarin/agnostic-planning-skills -g --skill '*' -a claude-code codex -y
```

- `-a` takes the agents you use, separated by spaces. For the full list of IDs, run `npx skills list --agent x`: the error message lists every valid agent.
- Replace `'*'` with a name, for example `--skill ship-gate`, to install a single skill.
- Add the language packs the same way, for example `npx skills add igmarin/rails-agent-skills -g --skill '*' -a claude-code -y`.
- `npx skills update -g` refreshes installed skills but never adds new ones. Run `add` again when a new skill ships.

The [profile setup guide](docs/profile-migration.md) covers a second computer, project-level installs, and removing skills an agent still lists.

## Using the skills

Describe the task and the agent loads the skill that matches:

| You ask | Skill that picks it up |
|---|---|
| "Take PROJ-123." | `intake`, then `heads-down`, then `ship-gate` |
| "Fix this bug: exports time out over 10k rows." | `heads-down` (bug mode), then `ship-gate` |
| "Ship it." or "Address these PR comments." | `ship-gate` |
| "I have an idea for an export marketplace. Poke holes in it." | `idea-preplan-interrogator` |
| "Rank this backlog with RICE and plan the sprint." | `plan-sprint` |
| "Write this week's status update, with risks." | `generate-status-report` |
| "Create those as GitHub issues in the Exports milestone." | `github-issue` |

## Skills

### Workflow

| Skill | What it does |
|---|---|
| `intake` | Turns a ticket into numbered Given/When/Then acceptance criteria, each with its proof, written as the PR body draft. |
| `heads-down` | Builds each AC test-first on a branch and commits when green. Bug and refactor modes. Stops only at the gates and hard stops above. |
| `ship-gate` | Tests, lint, diff-triggered checks, local review, AC evidence table, then a draft PR. Never merges. |

### Planning

| Skill | What it does |
|---|---|
| `idea-preplan-interrogator` | Questions a raw idea in rounds and writes a one-page pre-plan with a verdict: proceed, narrow, or don't build. |
| `plan-sprint` | Ranks a backlog (RICE, MoSCoW, value vs. effort, WSJF), then picks tickets for a sprint, sets the goal and checks capacity. |
| `generate-status-report` | Status updates and risk registers. Unknown progress is "needs update"; every risk cites its evidence. |
| `github-issue` | Creates, updates, closes or moves GitHub issues, but only when you ask for that action directly. |

### Specialists

| Skill | What it does |
|---|---|
| `candor` | Keeps replies honest for a whole session: a position with its reason, the strongest real objection, and no fact stated as checked unless it was. |
| `judgment-gate` | Structures a go/no-go or ranking decision as narrow questions answered independently. You keep the final call. |

## Repository layout

```text
skills/<name>/SKILL.md   one skill, with optional references next to it
profiles.json            which skills each profile installs, across all five repos
directory.json           registry of this repo's skill paths
skills.sh.json           the groups shown above, used by installers
scripts/                 setup, Claude Code linking, local ocr review, validators
docs/                    profile setup guide, daily usage, profile model
```

## Contributing

Run the checks before opening a pull request:

```sh
./scripts/validate-skills.sh                 # registry, frontmatter, descriptions
bash scripts/validate-evals.sh               # personal-evals scenarios against schema.json
python3 scripts/validate-profiles.py         # profiles and clean installs; needs all five repos as siblings
bash scripts/test-link-claude-skills.sh
npx -y markdownlint-cli2@0.24.2 '**/*.md'
```

- Register a new skill in `directory.json` and `skills.sh.json`. Add it to `profiles.json` only if a profile should install it.
- See [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/](docs/index.md) for more.

## Migration

| Old entry | Use |
|---|---|
| `work-router` | The workflow in this README; the agent picks `intake`, `heads-down`, or `ship-gate` from the request |
| `requirements-clarifier`, `create-prd`, `review-prd`, `plan-tickets` | `intake` for AC; `idea-preplan-interrogator` with a paste prompt when you need a PRD |
| `prioritize-backlog`, `estimate-tasks` | `plan-sprint` |
| `identify-risks` | `generate-status-report` |
| `task-complexity-classifier`, `create-retrospective`, `llm-judgment-layer` | Removed, no replacement |
| `product-owner`, `project-manager`, `tech-lead`, `delivery-lead` | Describe the task; no persona skills |

## License

[MIT](LICENSE)
