# Repository guidance

- `directory.json` is the skill registry. Keep every listed path valid.
- `profiles.json` is the install allowlist; update it with registry changes.
- The workflow is `intake` → `heads-down` → `ship-gate`. Only the human-in-the-loop gates in `heads-down` stop it; do not add other blocking checkpoints.
- `github-issue` owns GitHub issue mutations.
- Skill descriptions are one "Use when ..." sentence of at most 300 characters.
- Keep machine-specific MCP/editor configuration out of this repository.
- Run `scripts/validate-skills.sh`, `bash scripts/validate-evals.sh` (needs `ruby`), and `python3 scripts/validate-profiles.py` after changes. `intake`, `heads-down`, `ship-gate`, `idea-preplan-interrogator`, and `candor` each have three scenarios in `personal-evals/`: happy path, edge case, and should not trigger. The profile validator needs all five repositories checked out as siblings.
