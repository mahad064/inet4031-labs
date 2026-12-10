# Tools — Week 11, Applied Data Science track

## Verified installed — 2026-12-09 20:57 CST, this workspace

| Tool | Version verified | How |
|---|---|---|
| Python 3 | 3.12.3 | `python3 --version` |
| pandas | 2.1.4 | `python3 -c "import pandas"` |
| matplotlib | 3.6.3 | `python3 -c "import matplotlib"` |
| scipy | 1.11.4 | `python3 -c "import scipy"` |
| numpy | 1.26.4 | `python3 -m pip list` |
| Git | 2.43.0 | `git --version` |
| curl | installed | `which curl` |
| kubectl / k3s / psql / pg_isready / pip-audit | NOT INSTALLED here | `which` — recorded as NOT RUN, not as passed |

`requirements.txt` pins pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4.
CI installs them with `pip install -r capstone/data-science/requirements.txt`
and also installs pip-audit for the dependency scan.

## Required in Week 11

| Tool | Purpose | How it is verified |
|---|---|---|
| Python 3 (standard library only) | Run `generate_tickets.py`, run data-quality checks in the evidence script | `python3 --version` in `evidence/<ts>/versions.txt` |
| Git | Branch `week11-kickoff`, commit, push, PR | `git --version`, `evidence/<ts>/git.txt` |
| Bash, `sha256sum`, `wc`, `date` | Evidence script helpers | Script fails visibly if a helper is missing |
| `curl` | Prometheus check, only if `PROMETHEUS_URL` is set | Recorded in versions, otherwise NOT RUN |

Python modules used (all standard library, no install needed):
`csv`, `random`, `datetime`, `pathlib`, `collections`

No new Python packages are required in Week 11.

## Recorded if present (checkpoint only)

| Tool | Purpose | If absent |
|---|---|---|
| `kubectl` | `kubectl get nodes`, `kubectl get pods -A` (read-only) | Record `NOT INSTALLED`, check is `NOT RUN` |
| `k3s` | `k3s kubectl get nodes` (read-only) | Record `NOT INSTALLED`, check is `NOT RUN` |
| `psql` / `pg_isready` | PostgreSQL responds (read-only) | Record `NOT INSTALLED`, check is `NOT RUN` |
| Prometheus | `up` metric via `$PROMETHEUS_URL/api/v1/query?query=up` | If `PROMETHEUS_URL` is unset, check is `NOT RUN` |

## If you add a tool later

1. Add it to this file with version and purpose.
2. Pin the version (Python package: add to a `requirements.txt` with `==`).
3. Re-run `scripts/collect-evidence.sh` and file the new evidence folder.
4. Update the control matrix (DS-07) and risk register (R-11) if the change affects reproducibility.
