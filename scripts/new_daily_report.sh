#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <YYYY-MM-DD> <morning|midday|evening|github_build|leetcode_login_check|leetcode_debug>"
  exit 1
fi
DATE="$1"; KIND="$2"; OUT="reports/${DATE}_${KIND}.md"
mkdir -p reports
[[ -f "$OUT" ]] && { echo "Report already exists: $OUT"; exit 0; }
cat > "$OUT" <<TPL
# ${KIND//_/ } Report — $DATE

## Summary
- 

## Status
- 

## Next Action
- 
TPL
echo "Created $OUT"
