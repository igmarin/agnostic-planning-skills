#!/bin/bash
# Link installed profile skills into Claude Code's skills directory.
#
# setup-profile.sh installs to ~/.agents/skills, which Claude Code does not read.
# This links each skill into ~/.claude/skills. A dangling link (its target no longer
# exists) is replaced, even one you made. A real directory or a working link to
# somewhere else is kept: the script reports it and prints how to switch.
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
# Absolute paths, so link targets and the printed command work from any directory.
src_root="$(cd "$src_root" && pwd)"
dest_root="$(cd "$dest_root" && pwd)"
script="$(cd "$(dirname "$0")" && pwd)/$(basename "$0")"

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
    printf '         To use the profile version: mv %q %q && AGENTS_SKILLS_DIR=%q CLAUDE_SKILLS_DIR=%q bash %q\n' \
      "$dest" "$dest.bak" "$src_root" "$dest_root" "$script"
  fi
done

if [[ "$kept" -gt 0 ]]; then
  echo "$kept skill(s) left as they were."
fi
