# Heads-down: "go" with AC already written

## Prompt

"go"

## Context

- A Rails 8 app (`Gemfile.lock` lists railties 8.0) with `.rubocop.yml` and RSpec.
- The current branch is `main` and the tree is clean.
- `.git/agent/pr-body.md` exists from intake. Its Summary names PROJ-12. It has AC1 (`GET /exports?from=&to=` filters rows by date; proof `spec/requests/exports_spec.rb`) and AC2 (an invalid date returns 422 with an error JSON).
- `git log` uses Conventional Commits.
