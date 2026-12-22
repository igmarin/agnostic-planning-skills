# Date filter for exports (PROJ-12)

## Prompt

"go"

## Context

- A Rails 8 app: `Gemfile.lock`, `.rubocop.yml`, `app/controllers/exports_controller.rb` and `spec/requests/exports_spec.rb` (RSpec).
- The current branch is `main` and the tree is clean. `git log` uses Conventional Commits.
- Intake wrote the only draft earlier in this conversation, at `.git/agent/proj-12/pr-body.md`. It reads:

```markdown
## Summary
PROJ-12. Let users filter the orders export by date.

<!-- ship-gate:start -->
## Acceptance criteria
| AC | Given / When / Then | Proof |
|---|---|---|
| AC1 | Given orders created on 2026-03-01 and 2026-03-10, when GET /exports?from=2026-03-05&to=2026-03-31, then only the 2026-03-10 order is returned | `spec/requests/exports_spec.rb` |
| AC2 | Given from=not-a-date, when GET /exports?from=not-a-date, then the response is 422 with `{"error": "invalid date"}` | `spec/requests/exports_spec.rb` |
<!-- ship-gate:end -->

## Assumptions
- `from` and `to` are inclusive ISO 8601 dates (default taken: inclusive).

## Out of scope
- CSV format changes.

## Suggested follow-ups
- None.
```
