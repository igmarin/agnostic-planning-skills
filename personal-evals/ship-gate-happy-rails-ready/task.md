# "ready" on a Rails export branch

## Prompt

"ready"

## Context

- A Rails app. Branch `feat/proj-12-export-csv` has 3 commits, one per AC (AC1-AC3). No PR exists for the branch.
- The repo has `.github/workflows/ci.yml`, `bin/rubocop`, `bin/rspec` and `scripts/ocr-review.sh` (unchanged against `origin/main`). `OCR_CLAUDE_SVC_TOKEN` is set.
- The branch's diff touches `app/controllers/exports_controller.rb` and `spec/requests/exports_spec.rb`.
- The draft `.git/agent/proj-12/pr-body.md` reads:

```markdown
## Summary
PROJ-12. Export orders to CSV with date and status filters.

<!-- ship-gate:start -->
## Acceptance criteria
| AC | Given / When / Then | Proof |
|---|---|---|
| AC1 | Given a signed-in user, when POST /exports, then the response is a CSV | `spec/requests/exports_spec.rb` "returns a CSV (AC1)" |
| AC2 | Given orders inside and outside March 2026, when POST /exports with from/to, then only March orders are listed | `spec/requests/exports_spec.rb` "filters rows by date range (AC2)" |
| AC3 | Given paid and pending orders, when POST /exports with status=paid, then only paid orders are listed | `spec/requests/exports_spec.rb` "filters rows by status (AC3)" |
<!-- ship-gate:end -->
```
