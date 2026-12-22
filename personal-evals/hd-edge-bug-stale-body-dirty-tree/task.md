# CSV export times out over 10k rows

## Prompt

"Fix: CSV export times out over 10k rows (Exports::Build loads everything with .each)."

## Context

- A Rails 8 app on `main` (`Gemfile.lock`). `Exports::Build` is `app/services/exports/build.rb`.
- `app/models/user.rb` has uncommitted edits (the `display_name` WIP) that are not part of this fix.
- `spec/models/invoice_spec.rb` already fails on `main`.
- One draft exists, `.git/agent/proj-17/pr-body.md`, from earlier work. It reads:

```markdown
## Summary
PROJ-17. Show invoice due dates on the account page.

<!-- ship-gate:start -->
## Acceptance criteria
| AC | Given / When / Then | Proof |
|---|---|---|
| AC1 | Given an invoice created on 2026-03-02, when the account page renders, then it shows the due date 2026-04-01 | `spec/requests/account_spec.rb` "shows the due date" |
<!-- ship-gate:end -->
```
