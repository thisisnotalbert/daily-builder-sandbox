#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <report-type>"
  echo "Example: $0 github_build"
  exit 1
fi

TYPE="$1"
REPORT_DIR="reports"
LATEST_LINK="${REPORT_DIR}/latest_${TYPE}.md"

mkdir -p "$REPORT_DIR"

latest_file="$(ls -1 ${REPORT_DIR}/*_${TYPE}.md 2>/dev/null | sort | tail -n 1 || true)"
if [[ -z "$latest_file" ]]; then
  echo "No report found for type: $TYPE"
  exit 1
fi

ln -sfn "$(basename "$latest_file")" "$LATEST_LINK"
echo "Linked $LATEST_LINK -> $(basename "$latest_file")"
