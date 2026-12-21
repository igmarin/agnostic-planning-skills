# Ship gate: Rails branch ready for its draft PR

## Prompt

"ready"

## Context

- A Rails app. Branch `feat/proj-12-export-csv` has 3 heads-down commits (AC1-AC3).
- `.git/agent/pr-body.md` Summary names PROJ-12 and has an AC table with 3 rows.
- No PR exists for the branch.
- `.github/workflows/ci.yml` runs `bin/rubocop` and `bin/rspec`.
- `scripts/ocr-review.sh` exists and is unchanged against `origin/main`. `OCR_CLAUDE_SVC_TOKEN` is set.
- The diff touches `app/controllers/exports_controller.rb` (uses `params.permit`) and `spec/requests/exports_spec.rb`.
