#!/usr/bin/env bash
# Checks each skills/*/SKILL.md for frontmatter with name and description.
set -euo pipefail

status=0
for file in skills/*/SKILL.md; do
  head -n 1 "$file" | grep -q '^---$' || { echo "missing frontmatter: $file"; status=1; }
  grep -q '^name:' "$file" || { echo "missing name: $file"; status=1; }
  grep -q '^description:' "$file" || { echo "missing description: $file"; status=1; }
done
exit "$status"
