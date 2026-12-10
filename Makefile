.PHONY: test check-reports scaffold-help

test:
	./tests/test_check_reports.sh
	PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests -p "test_*.py"

check-reports:
	./scripts/check_reports.sh

scaffold-help:
	@echo "Usage: ./scripts/new_daily_report.sh <YYYY-MM-DD> <kind>"
	@echo "Kinds: morning midday evening github_build leetcode_login_check leetcode_debug"
