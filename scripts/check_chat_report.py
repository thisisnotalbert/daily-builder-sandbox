#!/usr/bin/env python3
"""Validate a short chat report without sending it."""
import argparse
import sys
from pathlib import Path


def validate(text: str, max_lines: int = 5, max_chars: int = 700) -> list[str]:
    errors = []
    if not text.strip():
        errors.append('report is empty')
    if len(text.splitlines()) > max_lines:
        errors.append(f'exceeds {max_lines} lines')
    if len(text) > max_chars:
        errors.append(f'exceeds {max_chars} characters')
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('file', help='UTF-8 report file, or - to read stdin')
    args = parser.parse_args()
    try:
        text = sys.stdin.read() if args.file == '-' else Path(args.file).read_text(encoding='utf-8')
        errors = validate(text)
    except (OSError, UnicodeError) as exc:
        print(f'Cannot read report: {exc}', file=sys.stderr)
        return 2
    if errors:
        print('; '.join(errors), file=sys.stderr)
        return 1
    print('Report fits chat limits.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
