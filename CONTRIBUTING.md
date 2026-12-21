# Contributing

Rules and checks for changing the skills, profiles or docs in this repo. The workflow itself is described in the [README](README.md).

## Rules

- Put a new skill in `skills/<name>/SKILL.md`, with `name` equal to the folder name. Register its path in `directory.json` and add it to one group in `skills.sh.json`.
- Add the skill to `profiles.json` only if a profile should install it. That file maps skills across all five suite repos.
- When you add or remove a skill, update the README's Skills table and, if a profile changes, the skill counts in its Profiles table.
- Write the `description` as one "Use when ..." sentence of at most 300 characters. Keep `SKILL.md` at 500 lines or fewer.
- Do not add router, persona or orchestration skills. The workflow is `intake` → `heads-down` → `ship-gate`, and it stops only at the gates and hard stops listed in the README.
- Do not commit machine-specific editor or MCP config, absolute home paths (`validate-profiles.py` rejects them in Markdown), or bundled review binaries.

## Checks

Run these before opening a pull request:

```sh
./scripts/validate-skills.sh            # registry, frontmatter, description length, SKILL.md size; needs jq
bash scripts/validate-evals.sh          # personal-evals scenarios against schema.json; needs ruby
python3 scripts/validate-profiles.py    # profile clean installs, registries, .md link targets and #anchors, incl. github.com/igmarin links (skips code fences, report.md)
bash scripts/test-link-claude-skills.sh
npx -y markdownlint-cli2@0.24.2 '**/*.md'
```

CI (`.github/workflows/ci.yml`) runs all of these except `validate-profiles.py`. That one runs only locally, because it needs all five repos checked out as siblings of this one.

To review a branch locally with `ocr`, run `scripts/ocr-review.sh --from main`. It needs `npm i -g @alibaba-group/open-code-review` and an Anthropic API key in `OCR_CLAUDE_SVC_TOKEN`.
