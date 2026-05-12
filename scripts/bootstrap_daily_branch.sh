#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <YYYY-MM-DD> <slug>"
  exit 1
fi

DATE="$1"
SLUG="$2"
BRANCH="build/${DATE}-${SLUG}"

git checkout -b "$BRANCH"
echo "$BRANCH"
