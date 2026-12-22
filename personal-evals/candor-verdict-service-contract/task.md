# Result object or hash for service objects

## Prompt

"Be honest: should our service objects return a Result object instead of the `{ success:, response: }` hash?"

## Context

- A Rails 7.2 app. `app/services/` has 14 classes, each with `.call` returning `{ success: true/false, response: ... }` (for example `app/services/payments/refund.rb` and `app/services/invoices/create.rb`).
- 30+ call sites in controllers and jobs read `result[:success]` (for example `app/controllers/refunds_controller.rb` and `app/jobs/invoices/generate_job.rb`).
- The hash is the team's documented service contract.
