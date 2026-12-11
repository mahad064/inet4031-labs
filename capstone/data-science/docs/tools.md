# Tools — Applied Data Science

## Verified on Ubuntu, December 11, 2026

| Tool | Observed version |
|---|---|
| Ubuntu | 26.04.1 LTS ARM64 |
| Python | 3.14.4 |
| pandas | 3.1.2 |
| matplotlib | 3.11.2 |
| scipy | 1.18.1 |
| numpy | 2.5.5 |
| csvkit | 2.2.0 |
| pip-audit | 2.10.1 |
| Git | 2.53.0 |
| k3s / kubectl server | v1.37.3+k3s1 |
| Docker | 29.1.3 |
| Docker Compose | 2.40.3 |
| jq | 1.8.1 |
| PostgreSQL | 15 (existing Docker container) |

The virtual environment is ~/data-science-venv. Actual installed Python packages are recorded in [dependencies.txt](ubuntu-evidence/dependencies.txt). Existing requirements.txt retains the earlier Python 3.12 CI pins; do not assume these older pins work on Python 3.14. For the Ubuntu environment, use the recorded dependency list in a fresh virtual environment and validate the pipeline. The two environments have not been tested for identical chart bytes.

Setup used python3-venv and jq through apt, then pandas, matplotlib, scipy, csvkit and pip-audit through pip in the virtual environment. No system pip installation was used. Verify via python --version, python -m pip list, python -m pip check, python -m pip_audit, kubectl get nodes, and kubectl get pods -A.

Prometheus, DuckDB CLI, local psql client and OpenTofu were not verified. PostgreSQL was checked using the existing Docker container. Record actual results when restoring the remaining services.
