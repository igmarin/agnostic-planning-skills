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

echo "link-claude-skills: all checks passed"
