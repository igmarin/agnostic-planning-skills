# Install and switch skill profiles

How to install, update, switch and remove skill profiles on one or more computers. For what each skill does and the `intake` → `heads-down` → `ship-gate` workflow, see the [README](../README.md).

```sh
bash scripts/setup-profile.sh ruby-rails-rust
```

## Where skills live

Edit skills only in their five source repositories, kept as sibling folders under one projects root:

```text
<projects-root>/
  agnostic-planning-skills/   this repo; the setup scripts and profiles.json
  ruby-core-skills/
  rails-agent-skills/
  rust-core-skills/
  elixir-phoenix-skills/
```

The installer copies the chosen profile into `~/.agents/skills`. Treat that directory as generated: an edit there is lost on the next setup. Each skill folder name matches the `name` in its `SKILL.md` frontmatter.

## Choose a profile

Pick one profile per skills directory. Skill counts come from [profiles.json](../profiles.json), including inherited skills.

| Profile | Skills | Includes |
|---|---|---|
| `foundation` | 9 | Workflow and planning skills from this repo |
| `ruby-rails` | 22 | Foundation, Ruby and Rails |
| `ruby-rails-rust` | 24 | Foundation, Ruby, Rails and Rust |
| `rust` | 11 | Foundation and Rust |
| `elixir-phoenix` | 43 | Foundation and Elixir/Phoenix |

If you switch stacks often, install the combined profile (`ruby-rails-rust`) once instead of switching.

## What setup does

```mermaid
flowchart TD
  start["bash scripts/setup-profile.sh PROFILE"] --> check["Check every existing checkout, read-only"]
  check -- "a check fails" --> stop["Stop; nothing changed"]
  check -- "all pass" --> update["Switch each checkout to main and pull --ff-only, or clone a missing repo"]
  update --> tip["Verify HEAD equals the upstream tip"]
  tip -- "mismatch" --> stop2["Stop"]
  tip --> install["install-profile.py copies the profile into ~/.agents/skills"]
  install --> archive["Skills of the old profile move to ~/.agents/skill-profile-backups"]
  archive --> link["Optional: link-claude-skills.sh links them into ~/.claude/skills"]
```

`scripts/setup-profile.sh` uses the parent folder of this checkout as the projects root, or the second argument if you pass one. This checkout must be named `agnostic-planning-skills`.

The read-only check stops setup when an existing checkout:

- is not a Git checkout;
- has uncommitted changes (`.clinerules` files are ignored);
- has no local `main` branch, or its `main` does not track `<remote>/main`;
- fetches from anywhere other than `igmarin/<repository>` on GitHub. HTTPS and SSH clones both pass, and the URL is checked after any `url.*.insteadOf` rewrite.

To fix a rejected remote:

```sh
git -C <path-to-checkout> remote get-url origin
git -C <path-to-checkout> remote set-url origin https://github.com/igmarin/<repository>.git
```

Only after every checkout passes does setup switch, pull or clone anything. It then runs `scripts/install-profile.py`, which:

- copies each skill folder (no links) into `~/.agents/skills` and records the active profile in `~/.agents/skills/.skill-profile.json`;
- leaves skills it did not install alone;
- stops if a skill it would install already exists and it did not install it. Pass `--backup-conflicts` to `install-profile.py` to back that folder up and continue;
- on a switch, moves skills that are not in the new profile to `~/.agents/skill-profile-backups/<timestamp>/`.

If an agent does not show a newly installed skill, reload or restart it.

## Claude Code

Claude Code reads `~/.claude/skills`, not `~/.agents/skills`. After each setup or switch, run:

```sh
bash scripts/link-claude-skills.sh
```

It links each installed skill into `~/.claude/skills` and replaces dangling links (whose target no longer exists), including ones you made. It keeps your own copy of a skill and any working link to somewhere else, and prints the `mv` command to run if you want the profile version instead. A second run changes nothing. `AGENTS_SKILLS_DIR` and `CLAUDE_SKILLS_DIR` override both paths.

## Another computer

Clone this repo into the projects root and run the same command. Setup clones the other four repos next to it:

```sh
git clone https://github.com/igmarin/agnostic-planning-skills.git
cd agnostic-planning-skills
bash scripts/setup-profile.sh ruby-rails-rust
```

Each computer has its own `~/.agents/skills`. After you merge a skill change or switch profiles, rerun setup on every computer that uses it.

## Project-level install

When one project needs a different profile than your user-level one, install into the project:

```sh
python3 scripts/install-profile.py elixir-phoenix \
  --projects-root <projects-root> \
  --output /path/to/project/.agents/skills
```

`--projects-root` defaults to the parent of this checkout and `--output` to `~/.agents/skills`. Keep the generated folders out of the project's commits unless the project means to share them. Agents can load both the project and the user directory, and every stack profile repeats the foundation skills, so prefer one combined user profile.

## Install with `npx skills`

Use this to get the skills without cloning the five repos. It installs into `~/.agents/skills` and links or copies into each agent you name:

```sh
npx skills add igmarin/agnostic-planning-skills -g --skill '*' \
  -a claude-code codex devin antigravity cline kilo pi zed -y
```

- `-g` installs for the user instead of the current project.
- Replace `'*'` with one name, such as `ship-gate`, to install one skill.
- Agent IDs are separated by spaces. Pass an invalid one, `npx skills list --agent not-a-real-agent`, and the error lists every valid ID.
- `npx skills add --help` lists the other options.

`npx skills update -g` refreshes only the skills recorded in the lock file; it never installs a skill added to a repo later. Run `npx skills add ... --skill <name>` once for each new skill. To see whether the lock file knows a skill:

```sh
[ -n "${XDG_STATE_HOME:-}" ] && LOCK="$XDG_STATE_HOME/skills/.skill-lock.json" || LOCK="$HOME/.agents/.skill-lock.json"
grep -c '"<skill-name>"' "$LOCK"
```

`0` means that lock file has no record of the skill. If `XDG_STATE_HOME` changed since you installed, check the other path too.

## Personal defaults

`scripts/bootstrap-defaults.sh` installs a fixed set of skills with `npx skills add` for Claude Code, Codex, Devin, Antigravity, Cline, Kilo, Pi and Zed:

- from this repo: `intake`, `heads-down`, `ship-gate`, `candor`, `github-issue`;
- `dietrichgebert/ponytail` (every skill in it) and `ayghri/i-have-adhd`, each pinned to a commit.

```sh
bash scripts/bootstrap-defaults.sh
SKILLS_AGENTS="claude-code codex" bash scripts/bootstrap-defaults.sh   # other agents
```

It is safe to rerun, and it ends by checking that each skill has a `SKILL.md` in `~/.agents/skills`. The skills CLI (`skills@1.10.1`) and the third-party skills are pinned, so `npx skills update -g` does not move them: edit the pin in the script and rerun it. This repo's skills follow `main`.

## Removing skills an agent still lists

`npx skills add` links or copies each skill into the directories some agents read themselves. Switching profiles does not touch those directories, so an agent can keep listing a skill that is no longer installed, such as one removed in 6.0.0 (see the [CHANGELOG](../CHANGELOG.md)).

```sh
npx skills remove -g work-router
```

Without `-a`, it cleans the skill's links for every agent. Run `npx skills remove --help` for other options.

If `remove` does not find it, delete the folder or link yourself and reload the agent. For Claude Code:

```sh
rm -r ~/.claude/skills/<skill>
```

`rm -r` removes a copied folder or a symlink. It does not follow the symlink, so the copy in `~/.agents/skills` stays.
