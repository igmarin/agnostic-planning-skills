#!/bin/bash
# Link installed profile skills into Claude Code's skills directory.
#
# setup-profile.sh installs to ~/.agents/skills, which Claude Code does not read.
# This links each skill into ~/.claude/skills. It never overwrites a real directory
# or a link that points somewhere else: it reports it and tells you how to switch.
#
# Usage: bash scripts/link-claude-skills.sh
# Override locations with AGENTS_SKILLS_DIR and CLAUDE_SKILLS_DIR.
set -euo pipefail
shopt -s nullglob

src_root="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
dest_root="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

if [[ ! -d "$src_root" ]]; then
  echo "No skills found in $src_root. Run scripts/setup-profile.sh first." >&2
  exit 1
fi
mkdir -p "$dest_root"

kept=0
for dir in "$src_root"/*/; do
  src="${dir%/}"
  name="$(basename "$src")"
  dest="$dest_root/$name"

  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    continue
  elif [[ -L "$dest" && ! -e "$dest" ]]; then
    ln -sfn "$src" "$dest"
    echo "repaired $name (the old link pointed to a missing directory)"
  elif [[ ! -e "$dest" && ! -L "$dest" ]]; then
    ln -s "$src" "$dest"
    echo "linked   $name"
  else
    kept=$((kept + 1))
    echo "kept     $name: $dest is your own copy or a link to somewhere else."
    echo "         To use the profile version: mv \"$dest\" \"$dest.bak\" && bash $0"
  fi
done

if [[ "$kept" -gt 0 ]]; then
  echo "$kept skill(s) left as they were. Nothing was overwritten."
fi
