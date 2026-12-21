# Ship gate: Markdown repo, existing PR, changed review script

## Prompt

"ship it"

## Context

- A skills repo: Markdown only plus one shell script.
- Branch `chore/lean-agent-workflow` already has open draft PR #57.
- The branch's diff modifies `skills/ship-gate/SKILL.md`, `README.md` and `scripts/ocr-review.sh`.
- `.github/workflows` runs `scripts/validate-skills.sh` and markdownlint.
- `OCR_CLAUDE_SVC_TOKEN` is not set in the environment.
