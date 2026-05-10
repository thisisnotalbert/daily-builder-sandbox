#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <YYYY-MM-DD> <short-title>"
  exit 1
fi

DATE="$1"
TITLE="$2"
LABELS="build,daily"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found"
  exit 1
fi

gh issue create \
  --title "build: ${DATE} ${TITLE}" \
  --label "$LABELS" \
  --body "## Goal\n- One useful, reviewable improvement for ${DATE}.\n\n## Scope\n- Repo area: \n- Non-goals: \n\n## Checklist\n- [ ] Implement change\n- [ ] Add/update docs/tests\n- [ ] Verify locally\n- [ ] Open/Update PR\n\n## Evidence\n- Branch: \n- Commit: \n- PR: \n\n## Notes\n-"
