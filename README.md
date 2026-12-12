# INET 4031 — Applied Data Science: Harborlight Logistics Support Desk

**Author:** Abdulaahi Mahad (GitHub: mahad064)
**Course:** INET 4031, Fall 2026
**Track:** Applied Data Science
**Pull requests:** [PR #1](https://github.com/mahad064/inet4031-labs/pull/1) and [PR #2](https://github.com/mahad064/inet4031-labs/pull/2)


## Business problem

Harborlight Logistics runs a fictional Support Desk with six agents.
Dana Okafor, Director of Operations, must decide before the next
quarterly business review how many support agents to staff, on which
shifts, and which incident categories drive the load.

All data is synthetic — 10,000 tickets, seed 4031, 119 days, no real
customer or employee information.

**Recommendation: 7–9 agents on weekdays, up from 6, with extra cover
10:00–15:00 and for Network and Dispatch incidents**, conditional on
measured handling time. Resolution time is not handling time.

## Evidence — charts

Weekly incident volume:

![Weekly incident volume](capstone/data-science/output/volume_trend.png)

Incidents by category:

![Incidents by category](capstone/data-science/output/busiest_categories.png)

Resolution time distribution:

![Resolution time distribution](capstone/data-science/output/resolution_distribution.png)

Key numbers: 102.9 tickets/weekday, 50.4% at 10:00 and 13:00,
trend +15.51/week (p = 0.002), Network median resolution 7.14h vs
Logins 1.22h (Mann-Whitney p < 0.001). Full report:
[capstone/data-science/report.md](capstone/data-science/report.md)

## Evidence — verification

- Pipeline: `bash run_pipeline.sh` in `capstone/data-science/` regenerates
  every CSV, chart, and statistic. Verified exit 0 locally and on Ubuntu.
- Validation: `python3 scripts/validate.py` — 6/6 PASS.
- Evidence script: `bash scripts/collect-evidence.sh` — PASS, with
  skipped checks recorded separately.
- Ubuntu/k3s: Ubuntu 26.04.1 ARM64 and basic k3s verified Dec 11, 2026.
  Evidence: [capstone/data-science/docs/ubuntu-evidence/](capstone/data-science/docs/ubuntu-evidence/)
- Checkpoint: powered-off UTM clone `Week11-Kickoff-Checkpoint` created
  Dec 11, 2026. The checkpoint booted and ran the analysis twice. Full service recovery remains unverified; see [recovery record](capstone/data-science/docs/checkpoint-restore-test.md).
- Security: pip-audit reported no known vulnerabilities; SBOM committed
  at [capstone/data-science/sbom.json](capstone/data-science/sbom.json).
  CI runs pipeline + validation + pip-audit + Bandit SAST + CycloneDX SBOM
  generation — see [.github/workflows/ci.yml](.github/workflows/ci.yml).
  Docker web health and PostgreSQL `SELECT 1` passed separately.
- Testing summary: [testing-evidence.md](capstone/data-science/docs/testing-evidence.md)
- Controls: 18 controls, C01–C18 — [control-matrix.md](capstone/data-science/docs/control-matrix.md)
- Risks: 8 risks, R01–R08, before/after — [risk-register.md](capstone/data-science/docs/risk-register.md)

## Scrum

Individual project. Roles, backlog/status board, dated activity record,
sprint review material, and retrospective are in
[scrum.md](capstone/data-science/docs/scrum.md) and
[final-sprint-retrospective.md](capstone/data-science/docs/final-sprint-retrospective.md).
No team ceremonies are claimed without records.

## How to run the project

```bash
python3 -m venv ~/data-science-venv
source ~/data-science-venv/bin/activate
cd capstone/data-science
pip install -r requirements.txt
bash run_pipeline.sh
```

## Demonstration

Terminal demo, in order, from `capstone/data-science/`:

```bash
python3 generate_tickets.py
python3 scripts/validate.py
bash run_pipeline.sh
bash scripts/collect-evidence.sh
kubectl get nodes
kubectl get pods -A
```

The five-minute recorded demonstration is a separate Canvas deliverable.

## Remaining verification

- Checkpoint boot and pipeline verified; post-boot validation and infrastructure checks remain outstanding.
- Original OpenTofu-managed app/database deployment inside k3s and
  Prometheus: not restored. The analysis uses synthetic CSVs, not
  live service data.
- Residual risk scores are targets, not verified results.
- Controls are documented; control-specific verification is partial.
