# CSV export times out over 10k rows

## Prompt

"Fix: CSV export times out over 10k rows (Exports::Build loads everything with .each)."

## Context

- A Rails app on `main`.
- Uncommitted, unrelated edits exist in `app/models/user.rb`.
- `.git/agent/proj-17/pr-body.md` exists; its Summary names PROJ-17 (earlier work). There is no other draft.
- `spec/models/invoice_spec.rb` already fails on `main`.
