# Intake: Linear ticket with three behaviors

## Prompt

"Take ENG-412."

## Context

- A Rails 7.1 app with `rails-baseline` installed.
- Linear ENG-412 says: "Admins can export orders to CSV. Filter by date range. Non-admins get 403." One comment adds: "Use the existing Orders::Query for filtering."
- The repo has `app/controllers/admin/orders_controller.rb`, `app/queries/orders/query.rb` and `spec/requests/admin/orders_spec.rb`.
- There is no existing `<git-dir>/agent/pr-body.md`.
