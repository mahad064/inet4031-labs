# Security tests — INET 4031 Applied Data Science

Run 2026-12-11, local workspace (Python 3.12.3) and Ubuntu VM evidence
in [ubuntu-evidence/](ubuntu-evidence/). CI runs these on every push —
see [../../../.github/workflows/ci.yml](../../../.github/workflows/ci.yml).

## Results

| Test | Command | Result |
|---|---|---|
| SAST (Bandit, medium+) | `bandit -r -ll generate_tickets.py analyze.py scripts/validate.py` | PASS, exit 0. 0 medium, 0 high issues. |
| SAST (Bandit, all severities) | `bandit -r generate_tickets.py analyze.py scripts/validate.py` | 5 low issues, 0 medium/high — see below. |
| Dependency audit | `pip-audit -r requirements.txt` | PASS, exit 0. No known vulnerabilities found. |
| SBOM | `cyclonedx-py requirements --output-format JSON --output-file output/sbom.json requirements.txt` in CI; committed SBOM at [../sbom.json](../sbom.json) | Generated. pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4. |
| Dataset validation | `python3 scripts/validate.py` | 6/6 PASS, exit 0. |
| Secrets in repo | Manual check: no credentials, kubeconfig, private keys, or `.env` committed; `.gitignore` excludes `.env`, `*.pem`, `*.key`, `.venv/`, `evidence/` | Manual review reported no secrets; comprehensive history scan not verified. |
| Web / database (Ubuntu, Dec 11) | Docker web health, PostgreSQL `SELECT 1` | Passed separately in Docker, not k3s. See [ubuntu-evidence/](ubuntu-evidence/). |

## Low-severity Bandit findings

- B311 `random.Random(RANDOM_SEED)` in generate_tickets.py — intentional.
  The dataset is synthetic and must be reproducible from seed 4031.
  This random generator is never used for security or cryptography.
- B101 assert statements in generate_tickets.py (4) — dataset sanity
  checks (row count, date span, category present, resolution present).
  They are not a security control and are not relied on for one.

CI uses `bandit -r -ll` so medium/high findings fail the build,
while these documented low findings do not block a synthetic-data pipeline.

## Remaining security verification

- DAST: not run. There is no deployed web application from this
  data-science pipeline to scan; the Docker web service tested Dec 11
  is a separate course service.
- Policy-as-code enforcement: controls are documented in
  [control-matrix.md](control-matrix.md), with mixed verification statuses. Automated policy enforcement remains outstanding.
- Residual risk verification: target scores in
  [risk-register.md](risk-register.md) are not yet verified results.
