# Environment checkpoint

## Local workspace checkpoint — RUN 2026-12-09 20:57 CST (2026-12-10 02:57 UTC)

This is a checkpoint of the data-science environment in this workspace.
It is NOT the Ubuntu/k3s VM checkpoint. That VM checkpoint is still NOT RUN
(see below) and must not be claimed as passed.

| Field | Actual value |
|---|---|
| Environment | Local Linux workspace, Python 3.12.3, Git 2.43.0 |
| Date/time | 2026-12-09 20:57 CST / 2026-12-10 02:57 UTC |
| GitHub | mahad064/inet4031-labs, PR #1 head 32062ea, branch week11-kickoff |
| Tools verified | Python 3.12.3, pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4, numpy 1.26.4, Git 2.43.0, curl |
| Tools NOT installed here | kubectl, k3s, psql, pg_isready, pip-audit |
| Pipeline | `bash run_pipeline.sh` — exit 0. 10,000 tickets, 8,774 closed, 119 days. Trend slope 15.51/week, p = 0.002. Network median 7.14h vs Logins 1.22h, Mann-Whitney p < 0.001. |
| Validation | `python3 scripts/validate.py` — 6/6 PASS, exit 0 |
| Evidence script | `bash scripts/collect-evidence.sh` — Overall: PASS, exit 0. Evidence folder evidence/20261210-025819/ |
| Hashes | tickets.csv sha256 974983ddd3bf8ff601d83e520b5e9b1cc96837db681f7d8db812e2fca56436e9 |
| Evidence folder | evidence/20261210-025819/ — excluded by .gitignore, not committed; results above are the record |

## Ubuntu/k3s VM checkpoint — NOT RUN

Status: NOT RUN. Record actual results in Ubuntu; never mark checks passed without evidence.

1. Confirm the existing course application, database, Kubernetes and monitoring configuration.
2. Run the setup and evidence script in WEEK11.md. Review node readiness, expected pod states, web HTTP response, database SELECT 1, and Prometheus target values.
3. Record Ubuntu/Python versions, Git commit, namespace, evidence folder, and any failed or skipped tests.
4. Shut down the VM cleanly. In UTM, create a supported snapshot if available; otherwise make a powered-off VM backup/clone using UTM or Finder. Keep it outside Git. Record the actual checkpoint name and date.
5. Verify recovery using a separate copy if permitted; do not overwrite the working VM. Re-run checks on the recovered copy.

| Field | Actual value |
|---|---|
| VM name | Pending |
| Date/time | Pending |
| Git commit | Pending |
| Evidence folder | Pending |
| Checkpoint name/location | Pending |
| Restore test | Not run |

Do not commit private keys, credentials, kubeconfig, database dumps, or unreviewed infrastructure logs.
