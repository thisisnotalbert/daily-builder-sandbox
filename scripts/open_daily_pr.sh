#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "Usage: $0 <branch> <title> <body-file>"
  exit 1
fi

BRANCH="$1"
TITLE="$2"
BODY_FILE="$3"

if [[ ! -f "$BODY_FILE" ]]; then
  echo "Body file not found: $BODY_FILE"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found"
  exit 1
fi

CURRENT_BRANCH="$(git rev-parse --abbrev-ref HEAD)"
if [[ "$CURRENT_BRANCH" != "$BRANCH" ]]; then
  echo "Current branch '$CURRENT_BRANCH' does not match expected '$BRANCH'"
  exit 1
fi

gh pr create --base main --head "$BRANCH" --title "$TITLE" --body-file "$BODY_FILE"
