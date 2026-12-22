# Repository guidance

- `directory.json` is the skill registry. Keep every listed path valid.
- `profiles.json` is the install allowlist; update it with registry changes.
- The workflow is `intake` → `heads-down` → `ship-gate`. It stops only at the human-in-the-loop gates in `heads-down` and at the hard stops these three skills define (an unreadable ticket, a ticket that needs invented behavior, the same error after 3 different fixes, a second CI failure, more than one draft and no way to tell which, a ready PR the user did not ask to update, an active `gh` account that cannot write to the repo); do not add other blocking checkpoints.
- `github-issue` owns GitHub issue mutations.
- Skill descriptions are one "Use when ..." sentence of at most 300 characters.
- Keep machine-specific MCP/editor configuration out of this repository.
- Run `scripts/validate-skills.sh`, `bash scripts/validate-evals.sh` (needs `ruby`), and `python3 scripts/validate-profiles.py` after changes. `intake`, `heads-down`, `ship-gate`, `idea-preplan-interrogator`, and `candor` each have three scenarios in `personal-evals/`: happy path, edge case, and should not trigger. The profile validator needs all five repositories checked out as siblings.
