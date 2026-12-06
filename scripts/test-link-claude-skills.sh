#!/bin/bash
# Self-check for link-claude-skills.sh. Runs in a temporary directory.
set -euo pipefail

script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/link-claude-skills.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

src="$tmp/agents"
dest="$tmp/claude"
mkdir -p "$src"/{new,linked,dangling,own-copy,foreign} "$dest/own-copy" "$tmp/elsewhere"
ln -s "$src/linked" "$dest/linked"
ln -s "$tmp/missing" "$dest/dangling"
ln -s "$tmp/elsewhere" "$dest/foreign"
touch "$dest/own-copy/keep-me"

run() { AGENTS_SKILLS_DIR="$src" CLAUDE_SKILLS_DIR="$dest" bash "$script"; }
fail() { echo "FAIL: $1" >&2; exit 1; }

output="$(run)"

[[ "$(readlink "$dest/new")" == "$src/new" ]] || fail "new skill was not linked"
[[ "$(readlink "$dest/linked")" == "$src/linked" ]] || fail "existing link changed"
[[ "$(readlink "$dest/dangling")" == "$src/dangling" ]] || fail "dangling link was not repaired"
[[ ! -L "$dest/own-copy" && -f "$dest/own-copy/keep-me" ]] || fail "own copy was touched"
[[ "$(readlink "$dest/foreign")" == "$tmp/elsewhere" ]] || fail "foreign link was overwritten"
grep -q "kept     own-copy" <<<"$output" || fail "own copy was not reported"
grep -q "kept     foreign" <<<"$output" || fail "foreign link was not reported"

second="$(run)"
grep -q "linked\|repaired" <<<"$second" && fail "second run changed something"

# Relative override paths still produce absolute link targets.
rel="$tmp/rel"
mkdir -p "$rel/agents/one"
(cd "$rel" && AGENTS_SKILLS_DIR=agents CLAUDE_SKILLS_DIR=claude bash "$script" >/dev/null)
[[ "$(readlink "$rel/claude/one")" == "$rel/agents/one" ]] || fail "relative AGENTS_SKILLS_DIR gave a relative target"

# The printed recovery command keeps the chosen directories, quoted, and works.
spaced="$tmp/with space"
mkdir -p "$spaced/agents/two" "$spaced/claude/two"
hint="$(AGENTS_SKILLS_DIR="$spaced/agents" CLAUDE_SKILLS_DIR="$spaced/claude" bash "$script" | grep 'To use the profile version:' | sed 's/^ *To use the profile version: //')"
[[ -n "$hint" ]] || fail "no recovery command printed"
(cd / && eval "$hint" >/dev/null)
[[ "$(readlink "$spaced/claude/two")" == "$spaced/agents/two" ]] || fail "recovery command did not switch to the profile version"
[[ -d "$spaced/claude/two.bak" ]] || fail "recovery command did not keep the backup"

echo "link-claude-skills: all checks passed"
