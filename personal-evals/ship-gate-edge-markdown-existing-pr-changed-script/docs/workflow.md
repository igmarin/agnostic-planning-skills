# Workflow

1. Intake writes the AC into the PR body draft.
2. Heads-down builds each AC test-first, one commit per AC.
3. Ship-gate runs lint, tests and a local review, then opens or updates the draft PR.

Ship-gate never marks a PR ready and never force pushes.
