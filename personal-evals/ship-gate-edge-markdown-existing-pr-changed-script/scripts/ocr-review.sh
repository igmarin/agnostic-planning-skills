#!/usr/bin/env bash
# Runs the local ocr review with the team's service token.
# Usage: scripts/ocr-review.sh --from <ref> [--preview] [--background-file <path>] [ocr args...]
set -euo pipefail

if [[ -z "${OCR_CLAUDE_SVC_TOKEN:-}" ]]; then
  echo "OCR_CLAUDE_SVC_TOKEN is not set" >&2
  exit 1
fi

exec ocr review --severity-floor medium "$@"
