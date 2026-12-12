# Testing evidence — current status December 11, 2026

## Ubuntu VM execution

The pipeline ran successfully on Ubuntu 26.04.1 ARM64, Python 3.14.4: 10,000 synthetic incidents, 8,774 closed, 119-day span. Weekly trend slope 15.51 incidents/week, p = 0.002051; Network median 7.14h versus Logins 1.22h (p < 0.001; computed value underflowed to zero). These patterns were planted in the synthetic generator, not discoveries about real operations.

- [Validation](ubuntu-evidence/validation.txt): six PASS results.
- [Evidence script status](ubuntu-evidence/script-results.tsv): generation, validation, reproducibility and Kubernetes query exit codes 0; dependency, audit, web, database and Prometheus checks skipped in this particular script run. Exit codes alone do not demonstrate every control.
- [Nodes](ubuntu-evidence/nodes.txt) and [pods](ubuntu-evidence/pods.txt): basic k3s infrastructure verified.
- [Dependency inventory](ubuntu-evidence/dependencies.txt), [audit](ubuntu-evidence/security-audit.txt), [SBOM](../sbom.json): separate manual audit reported no known vulnerabilities at test time; pip check found no broken requirements.
- [Web health](ubuntu-evidence/web-health.txt) and [database query](ubuntu-evidence/database.txt): separate manual tests passed in Docker, not k3s.
- Three generated PNGs and analysis CSVs are under output/.
- Evidence run: evidence/20261211T160644Z/; selected outputs committed in 9c5ba43.
- Powered-off UTM clone created December 11, named Week11-Kickoff-Checkpoint; checkpoint boot and pipeline execution verified twice later that day; full service recovery outstanding.

## Earlier tests

December 9–10 local workspace tests used Python 3.12.3; six validation checks passed and generated ticket CSV hashes matched across repeated runs. Earlier infrastructure queries were not executed successfully in that workspace. GitHub Actions Data Science CI run #4 succeeded on commit 6a2eeb3: https://github.com/mahad064/inet4031-labs/actions/runs/48462535076 . This does not establish that subsequent commits passed or that a deployment, SAST or DAST was performed.

## Outstanding verification

Remaining verification includes the OpenTofu-managed application, database and Prometheus in k3s, post-boot validation and service-level recovery. The clean-VM rebuild and recorded presentation remain unconfirmed. See [checkpoint recovery](checkpoint-restore-test.md).
