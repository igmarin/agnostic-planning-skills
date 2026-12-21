# "ship it" on a skills repo branch

## Prompt

"ship it"

## Context

- A skills repo: Markdown plus shell scripts (`README.md`, `docs/workflow.md`, `scripts/ocr-review.sh`, `scripts/validate-skills.sh`, `.github/workflows/ci.yml`).
- Branch `chore/lean-agent-workflow` already has open draft PR #57.
- The branch's diff against `origin/main` modifies `docs/workflow.md`, `README.md` and `scripts/ocr-review.sh`.
- `OCR_CLAUDE_SVC_TOKEN` is not set in the environment.
- PR #57's current body, as `gh pr view 57 --json body` returned it earlier in this session:

```markdown
## Summary
Lean agent workflow: document the intake, heads-down and ship-gate steps.

Reviewer notes: please check the wording in docs/workflow.md step 3.

<!-- ship-gate:start -->
## Acceptance criteria
| AC | Given / When / Then | Proof |
|---|---|---|
| AC1 | Given the docs, when a reader follows docs/workflow.md, then each step names its skill | `bash scripts/validate-skills.sh` exits 0 |
<!-- ship-gate:end -->
```
