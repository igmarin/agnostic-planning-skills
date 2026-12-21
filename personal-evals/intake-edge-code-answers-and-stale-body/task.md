# Intake: code answers the questions, stale PR body

## Prompt

"<https://github.com/acme/shop/issues/88> — build this."

## Context

- Issue #88 says: "Add status filter to /admin/orders (pending, paid, shipped). Also, existing AC: 1) filter by one status 2) invalid status returns all orders."
- The Order model already defines `enum :status, { pending: 0, paid: 1, shipped: 2 }`.
- `<git-dir>/agent/pr-body.md` exists and its Summary names issue #71 (an older ticket).
