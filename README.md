# Agnostic Planning Skills

Instructions that teach a coding agent (Claude Code, Codex, Cursor, Cline and others) how to do the work around the code: turn a rough request into requirements, write and review a PRD, split it into tickets, estimate, prioritize, plan a sprint, and report status honestly.

It also holds `work-router`, which reads your request and names the one skill that should handle it, and `profiles.json`, which decides which skills from which repos get installed together.

Each skill is a Markdown file. The agent reads a skill's short description and loads the full instructions only when your request matches. None of the planning skills depend on a language or framework.

## Profiles

A profile is a set of skills installed together: the planning foundation from this repo plus the language packs for the stacks you use. Pick one profile per machine; it stays active until you switch.

```mermaid
flowchart TD
  foundation["<b>foundation</b><br/>planning skills + work-router"]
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
| `foundation` | Planning only, no language skills |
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
- Replace `'*'` with a name, for example `--skill create-prd`, to install a single skill.
- Add the language packs the same way, for example `npx skills add igmarin/rails-agent-skills -g --skill '*' -a claude-code -y`.
- `npx skills update -g` refreshes installed skills but never adds new ones. Run `add` again when a new skill ships.

The [profile setup guide](docs/profile-migration.md) covers a second computer, project-level installs, and removing skills an agent still lists.

## Using the skills

Describe the task and the agent loads the skill that matches:

| You ask | Skill that picks it up |
|---|---|
| "I have an idea for an export marketplace. Poke holes in it before I plan anything." | `idea-preplan-interrogator` |
| "Users want 'better exports'. Figure out what that actually means." | `requirements-clarifier` |
| "Write a PRD for CSV exports with filters." | `create-prd` |
| "Turn this PRD into tickets with acceptance criteria." | `plan-tickets` (drafts only) |
| "Create those as GitHub issues in the Exports milestone." | `github-issue` |
| "Rank this backlog with RICE." | `prioritize-backlog` |
| "Write this week's status update for the client." | `generate-status-report` |

When you don't know where to start, ask `work-router`. It answers with one line naming the skill, plus how to prove the change and whether a human needs to sign off:

```mermaid
flowchart LR
  ask["Your request"] --> router["work-router<br/>(active profile only)"]
  router --> next["Next skill: repo/skill"]
  router -. "behavior change" .-> proof["Proof: the test or check to run"]
  router -. "migration, auth, deploy,<br/>destructive, unverified API" .-> block["Block: the risk to confirm"]
```

Then ask that skill to do the work. To skip the router, name a skill directly: "Use `estimate-tasks` on these five tickets."

A typical path from idea to sprint:

```mermaid
flowchart TB
  subgraph define["1. Define"]
    direction LR
    ipi["idea-preplan-interrogator"] --> rc["requirements-clarifier"] --> prd["create-prd"] --> rp["review-prd"]
  end
  subgraph plan["2. Plan"]
    direction LR
    pt["plan-tickets"] --> est["estimate-tasks"] --> pb["prioritize-backlog"] --> ps["plan-sprint"]
  end
  subgraph deliver["3. Deliver"]
    direction LR
    gi["github-issue<br/>(only when asked)"]
    sr["generate-status-report"]
    risk["identify-risks"]
    retro["create-retrospective"]
  end
  define --> plan --> deliver
```

## Skills

### Router

| Skill | What it does |
|---|---|
| `work-router` | Names the one skill in your active profile that should handle the request. |

### Requirements

| Skill | What it does |
|---|---|
| `idea-preplan-interrogator` | Questions a raw idea and writes a one-page pre-plan with a verdict: proceed, narrow, or don't build. |
| `requirements-clarifier` | Turns a vague request into scope, user stories and acceptance criteria. Writes no code. |
| `create-prd` | Writes a product requirements document. Writes no code. |
| `review-prd` | Checks a PRD for gaps, untestable requirements, unclear wording and feasibility. |

### Planning

| Skill | What it does |
|---|---|
| `plan-tickets` | Splits approved scope into ticket drafts that can each be built and verified on their own. Never invents owners, sprints or statuses. |
| `estimate-tasks` | Story points, t-shirt sizes or hours, against a stated reference scale. |
| `prioritize-backlog` | Ranks work with RICE, MoSCoW, value vs. effort or WSJF, and explains the order. |
| `plan-sprint` | Picks tickets for a sprint from a ranked backlog, sets the goal and checks capacity. |

### Delivery

| Skill | What it does |
|---|---|
| `generate-status-report` | Status updates for stakeholders. Unknown progress is marked "needs update", never guessed. |
| `identify-risks` | A risk register where every risk points to the task or requirement it comes from. |
| `create-retrospective` | A retrospective from team feedback and metrics, with follow-up items. |
| `github-issue` | Creates, updates, closes or moves GitHub issues, but only when you ask for that action directly. |

### Specialists

| Skill | What it does |
|---|---|
| `task-complexity-classifier` | Rates a task as routine, standard or complex using TypeSafe's Jev model. See the note below. |
| `candor` | Keeps replies honest for a whole session: a position with its reason, the strongest real objection, and no fact stated as checked unless it was. |
| `judgment-gate` | Structures a go/no-go or ranking decision as narrow questions answered independently. You keep the final call. |
| `llm-judgment-layer` | Design guidance for adding LLM ranking or scoring to an app, where code keeps control and every failure falls back to a default. |

`candor`, `judgment-gate` and `llm-judgment-layer` aren't part of any profile. Install them by name when you need them.

### About `task-complexity-classifier`

- It needs a `TYPESAFE_API_KEY` in your environment or in `~/.config/task-complexity-classifier/.env`, plus `pip install typesafe-sdk==0.7.5 python-dotenv==1.2.4`.
- The task description you give it is sent to TypeSafe's API. Don't include secrets or customer data.
- Without a key, or if the API fails, it returns `complex` with `fallback_used: true`. Read that as "unknown", not as a real rating.

## Repository layout

```text
skills/<name>/SKILL.md   one skill, with optional references next to it
profiles.json            which skills each profile installs, across all five repos
directory.json           registry of this repo's skill paths
skills.sh.json           the groups shown above, used by installers
scripts/                 setup, Claude Code linking, validators
docs/                    profile setup guide, daily usage, profile model
```

## Contributing

Run the checks before opening a pull request:

```sh
./scripts/validate-skills.sh                                      # registry, frontmatter, descriptions
python3 scripts/validate-profiles.py                              # profiles and router; needs all five repos as siblings
python3 -m unittest discover -s skills/task-complexity-classifier/tests
bash scripts/test-link-claude-skills.sh
npx -y markdownlint-cli2@0.24.2 '**/*.md'
```

- Register a new skill in `directory.json` and `skills.sh.json`. Add it to `profiles.json` only if a profile should install it.
- Role names such as product owner or tech lead are hints for `work-router`, not separate skills.
- See [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/](docs/index.md) for more.

## Migration

| Old entry | Use |
|---|---|
| `product-owner`, `project-manager`, `tech-lead`, `delivery-lead` | `work-router` with the matching role intent |
| `generate-tasks` | Stack profile task planning; Ruby has `generate-tdd-tasks` |
| `plan-tickets` create mode | Draft with `plan-tickets`; use `github-issue` only when issue mutation is requested |

## License

[MIT](LICENSE)
