#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <YYYY-MM-DD>"
  exit 1
fi

DATE="$1"
DIR="reports"

if [[ ! -d "$DIR" ]]; then
  echo "No reports directory"
  exit 1
fi

count=$(ls -1 "$DIR/${DATE}"_*.md 2>/dev/null | wc -l | tr -d ' ')
echo "Date: $DATE"
echo "Report files: $count"
ls -1 "$DIR/${DATE}"_*.md 2>/dev/null || true
