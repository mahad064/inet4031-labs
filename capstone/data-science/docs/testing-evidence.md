# Actual Testing Evidence — summary (2026-12-10, this workspace, NOT the VM)

Tested against a fresh clone of mahad064/inet4031-labs, PR #1 head
(commit 32062ea, week11-kickoff). Do not present VM-only checks as passed.

## PR #1 version — scripts/validate.py
- PASS: minimum row count (10,000)
- PASS: unique IDs
- PASS: required fields
- PASS: allowed values (5 categories, 3 statuses)
- PASS: date coverage (119 days)
- PASS: resolution consistency
- Exit: 0

## PR #1 version — scripts/collect-evidence.sh
- python-version: 0, git-commit: 0, generate-first: 0, hashes-first: 0
- validate: 0, generate-second: 0, hashes-second: 0, reproducibility: 0 (diff of hashes — identical)
- dependencies: SKIPPED (no .venv), audit: SKIPPED
- nodes / ready / pods / services / rbac: exit 127 — kubectl NOT INSTALLED here
- web / prometheus / database: SKIPPED — env vars not set
- Evidence folder: evidence/20261210T005731Z/, status.tsv
- Exit: 0 (script records failures, it does not hide them)

## Earlier local package version — scripts/collect-evidence.sh
- Verify-only mode: PASS, data quality PASS
- --regenerate mode: PASS, determinism PASS (run 1 vs run 2 byte-for-byte identical)
- Data quality: total 10,000, closed 8,774, open 503, in_progress 723, missing_category 0, closed_missing_resolution 0, date_span_days 119
- Hashes: tickets.csv sha256 974983ddd3bf8ff601d83e520b5e9b1cc96837db681f7d8db812e2fca56436e9, rows 10,001 incl. header
- Infra: kubectl / k3s / psql / pg_isready NOT INSTALLED, Prometheus NOT RUN

## Challenge Demo re-run — 2026-12-10, ~/workspace/inet4031-challenge-demo

Assembled package, re-ran everything in this workspace (NOT the VM):

- `bash run_pipeline.sh`: exit 0. Created 10,000 tickets, closed 8,774,
  date span 119 days. Trend slope 15.51/week, p = 0.002. Network median
  7.14h vs Logins 1.22h, Mann-Whitney U p < 0.001. All 3 CSVs + 3 PNGs
  + stats.txt regenerated; numbers match `report.md`.
- `python3 scripts/validate.py`: 6/6 PASS, exit 0.
- `bash scripts/collect-evidence.sh` (verify-only): PASS, exit 0.
  Data quality PASS. Evidence folder evidence/20261210-022420/.
- `bash scripts/collect-evidence.sh --regenerate`: PASS, exit 0.
  Determinism PASS — run 1 vs run 2 byte-for-byte identical.
  (Both runs fell in the same second, so they shared that folder.)
- `bash scripts/collect-evidence-pr1.sh`: exit 0 (script records
  failures). python-version 0, generate-first 0, hashes-first 0,
  validate 0, generate-second 0, hashes-second 0, reproducibility 0.
  git-commit 128 (this package folder is not a git clone — expected).
  dependencies/audit SKIPPED, nodes/ready/pods/services/rbac 127
  (kubectl NOT INSTALLED), web/prometheus/database SKIPPED.
  Evidence folder evidence/20261210T022424Z/, status.tsv.
- Infra in environment.txt: kubectl NOT INSTALLED, k3s NOT INSTALLED,
  pg_isready NOT INSTALLED, PROMETHEUS_URL not set — all NOT RUN.
- Hashes (this run): tickets.csv sha256
  974983ddd3bf8ff601d83e520b5e9b1cc96837db681f7d8db812e2fca56436e9,
  rows 10,001 incl. header. Same hash as the earlier run — reproducible.
- Evidence folders are excluded by `.gitignore` and were removed
  from this package after the runs; results above are the record.

## Still NOT RUN — must run on the Ubuntu/k3s VM
- Working Ubuntu/k3s environment verification (nodes, pods, services)
- Tool installation on VM: python3-venv, pandas, matplotlib, pip-audit
- Environment checkpoint (UTM snapshot / backup, restore test)
- Web HTTP check, PostgreSQL SELECT 1, Prometheus up query
- CI/CD pipeline run on GitHub Actions (.github/workflows/ci.yml — proposed, not yet added to PR)
- Scrum records beyond the template in docs/scrum.md

## Fix run — 2026-12-09 20:57 CST, this workspace (NOT the VM)

For Challenge Documentation fix, before pushing to PR #1:

- `python3 --version`: 3.12.3. pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4, numpy 1.26.4, Git 2.43.0. kubectl / k3s / psql / pg_isready / pip-audit NOT INSTALLED here.
- `bash run_pipeline.sh`: exit 0. 10,000 tickets, 8,774 closed, 119 days. Trend 15.51/week, p = 0.002. Network 7.14h vs Logins 1.22h, p < 0.001. All 3 CSVs + 3 PNGs + stats.txt regenerated.
- `python3 scripts/validate.py`: 6/6 PASS, exit 0.
- `bash scripts/collect-evidence.sh`: Overall: PASS, exit 0. Evidence folder evidence/20261210-025819/.
- tickets.csv sha256 974983ddd3bf8ff601d83e520b5e9b1cc96837db681f7d8db812e2fca56436e9 — same as earlier runs, reproducible.
- VM checkpoint, kubectl/k3s/psql checks, and CI run on GitHub remain NOT RUN here.
