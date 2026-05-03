# daily-builder-sandbox

A minimal, practical template for running a **daily autonomous coding block** with an AI agent.

## What this repo gives you

- A daily run checklist focused on shipping one useful artifact.
- A lightweight report format for morning / midday / evening updates.
- A small, safe task bank (docs/tests/scripts/bugfixes).
- A reproducible command flow for branch → commit → PR.

## Quick start

1. Copy `templates/daily-plan.md` into your working notes.
2. Pick one task from `templates/task-bank.md`.
3. Run one focused build block (30–90 min).
4. Save report in `reports/YYYY-MM-DD_github_build.md`.
5. Open a PR with the template in `.github/pull_request_template.md`.

## Suggested daily policy

- Ship one useful improvement per day.
- Prefer small, reviewable changes.
- No force-push to shared branches.
- No secret exposure in logs or commits.

## Repository layout

- `templates/daily-plan.md` — daily execution plan template
- `templates/task-bank.md` — concrete, low-risk task ideas
- `.github/pull_request_template.md` — concise PR checklist
- `reports/` — local copies of daily build reports

## License

MIT
