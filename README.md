# daily-builder-sandbox

Practical starter template for a daily autonomous coding block.

## Includes
- Report scaffold generator (`scripts/new_daily_report.sh`)
- Report filename validator (`scripts/check_reports.sh`)
- Shell test for validator (`tests/test_check_reports.sh`)
- GitHub Action to run shell test on PR/push
- Simple Make targets for local usage

## Quick start
```bash
make scaffold-help
./scripts/new_daily_report.sh 2026-05-08 morning
make check-reports
make test
```

## Make targets
- `make test`
- `make check-reports`
- `make scaffold-help`

## Validate a chat report

Before sending a short report, check its text without posting it:

```bash
python3 scripts/check_chat_report.py path/to/report.txt
printf "Status update" | python3 scripts/check_chat_report.py -
python3 -m unittest discover -s tests -p 'test_*.py'
```

The checker rejects empty reports and reports over five lines or 700 Unicode
characters. Exit status is 0 for valid input, 1 for a validation failure, and 2
for a file read error. It does not send messages or validate delivery.
