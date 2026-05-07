#!/usr/bin/env bash
set -euo pipefail
REPORT_DIR="reports"
ALLOWED_SUFFIXES=(morning midday evening github_build leetcode_login_check leetcode_debug)
[[ -d "$REPORT_DIR" ]] || { echo "No reports directory found; nothing to check."; exit 0; }
fail=0
for f in "$REPORT_DIR"/*.md; do
  [[ -e "$f" ]] || continue
  base=$(basename "$f")
  if [[ ! "$base" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}_(.+)\.md$ ]]; then
    echo "Invalid report filename: $base"; fail=1; continue
  fi
  suffix="${BASH_REMATCH[1]}"
  ok=0
  for a in "${ALLOWED_SUFFIXES[@]}"; do [[ "$suffix" == "$a" ]] && ok=1 && break; done
  [[ $ok -eq 1 ]] || { echo "Unknown report type in filename: $base"; fail=1; }
done
[[ $fail -eq 0 ]] || { echo "Report check failed."; exit 1; }
echo "Report check passed."
