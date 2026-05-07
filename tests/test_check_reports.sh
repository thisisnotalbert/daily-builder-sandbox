#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/reports"; cp "$ROOT/scripts/check_reports.sh" "$TMP/check_reports.sh"; chmod +x "$TMP/check_reports.sh"
: > "$TMP/reports/2026-05-07_morning.md"; : > "$TMP/reports/2026-05-07_github_build.md"
(cd "$TMP" && ./check_reports.sh)
: > "$TMP/reports/2026-05-07_unknown.md"
if (cd "$TMP" && ./check_reports.sh >/dev/null 2>&1); then echo "Expected failure"; exit 1; fi
echo "tests/test_check_reports.sh passed"
