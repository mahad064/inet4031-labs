# Week 11 kickoff — Applied Data Science

## Business problem
Harborlight Logistics has a fictional six-agent support desk. Analyze synthetic incident volume, category and resolution duration to inform later staffing options. The existing generator creates 10,000 tickets across 120 days using seed 4031. See DATA.md. Do not treat simulated patterns as real-world findings.

## Ubuntu setup
From this directory:
```bash
sudo apt update
sudo apt install -y python3 python3-venv curl postgresql-client
python3 -m venv .venv
.venv/bin/python -m pip install pandas matplotlib pip-audit
bash scripts/collect-evidence.sh
```
These are proposed track tools; the existing generator and validator need only Python standard library. Use the existing course Kubernetes environment, not a new cluster. If k3s uses sudo, configure authorized kubectl access as instructed in class. Do not change shared infrastructure without permission.

Set COURSE_NAMESPACE, WEB_URL, PROMETHEUS_URL and PGDATABASE to the actual course values if known; use the course's approved database authentication (never put credentials in Git). Rerun the script after configuration. Review status.tsv and individual outputs; skipped checks remain incomplete. A Kubernetes authorization denial for secrets may be desirable; inspect the actual result.

## Deliverables
- docs/control-matrix.md: 18 controls and verification plan.
- docs/risk-register.md: baseline and target residual risks.
- docs/environment-checkpoint.md: VM checkpoint procedure and record.
- scripts/validate.py and scripts/collect-evidence.sh: repeatable dataset and environment checks.
- DATA.md and existing output: synthetic dataset and documented assumptions.

## Week 12–14 backlog
Week 12: verify baseline, analyze volume by date/category and resolution distributions, address quality issues.
Week 13: build reproducible analysis pipeline, review controls and risks, capture before/after evidence.
Week 14: demonstrate pipeline, findings, security, limitations, and team contributions.

## Status
Kickoff documents and scripts prepared. VM execution, actual checkpoint, tool installation, and control verification are pending. Evidence is local by default; publish only reviewed and sanitized outputs.
