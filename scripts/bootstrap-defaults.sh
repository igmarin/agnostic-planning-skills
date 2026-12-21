#!/usr/bin/env bash
# Install the personal default skills on this computer, for every agent.
# Safe to re-run: `npx skills add` overwrites in place.
#
# Third-party skills and the skills CLI are pinned. `skills update -g` leaves pinned
# skills alone, so re-run this script to apply a change here. To move a pin, read the
# upstream diff from the current commit, then replace the SHA below.
# This repo's own skills are not pinned: they follow main.
# Usage: bash scripts/bootstrap-defaults.sh
# Override agents with: SKILLS_AGENTS="claude-code codex" bash scripts/bootstrap-defaults.sh
set -euo pipefail

agents="${SKILLS_AGENTS:-claude-code codex devin antigravity cline kilo pi zed}"

read -ra agent_list <<<"$agents"

command -v npx >/dev/null || { echo "npx not found: install Node.js first." >&2; exit 1; }
skills_cli="skills@1.10.1"

# source | skills ('*' = every skill in the repo)
defaults=(
  "igmarin/agnostic-planning-skills|intake heads-down ship-gate candor github-issue"
  "dietrichgebert/ponytail@ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10|*"
  "ayghri/i-have-adhd@96a92da5487826d419eaaedaec8dd533ddb72a9f|i-have-adhd"
)

for entry in "${defaults[@]}"; do
  repo="${entry%%|*}"
  names="${entry#*|}"
  args=()
  read -ra list <<<"$names"  # read, not word-splitting: keeps "*" from globbing
  for name in "${list[@]}"; do args+=(--skill "$name"); done
  echo "==> $repo ($names)"
  npx -y "$skills_cli" add "$repo" -g "${args[@]}" -a "${agent_list[@]}" -y
done

echo "==> Verify"
missing=0
for skill in intake heads-down ship-gate candor github-issue i-have-adhd \
  ponytail ponytail-audit ponytail-debt ponytail-gain ponytail-help ponytail-review; do
  if [[ -f "$HOME/.agents/skills/$skill/SKILL.md" ]]; then
    echo "ok       $skill"
  else
    echo "MISSING  $skill"
    missing=1
  fi
done
[[ "$missing" == 0 ]] || exit 1

echo "Restart open agents so they pick up the new skills."
