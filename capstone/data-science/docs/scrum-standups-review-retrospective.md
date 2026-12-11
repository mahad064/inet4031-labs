# Scrum record — stand-ups, sprint review, retrospective

Individual project, Abdulaahi Mahad. This supplements [scrum.md](scrum.md).
These are individual stand-up notes reconstructed from actual project
evidence (commits, CI runs, Ubuntu evidence), not team ceremonies.
No team meetings, attendance, or external board are claimed.

## Individual stand-ups

### Dec 9, 2026
- Done: Applied Data Science track confirmed, fresh pipeline built,
  10,000 synthetic tickets seed 4031, report recommending 7–9 agents.
- Next: fix GitHub PR #1, add charts to slides, verify staffing math.
- Blocked: GitHub API push returned 403 — no write access for the app.

### Dec 10, 2026
- Done: PR #1 updated via browser uploads (6 commits, 36 files),
  CI passed on GitHub, slide 11 corrected, SAST/SBOM added locally.
- Next: Ubuntu/k3s verification, checkpoint, recording.
- Blocked: VM checkpoint and terminal demo recording not yet run.

### Dec 11, 2026
- Done: Ubuntu 26.04.1 ARM64 verified, k3s installed and node Ready,
  pipeline and validation run on Ubuntu, SBOM committed, dependency
  audit clean, Docker web health and PostgreSQL SELECT 1 passed,
  UTM checkpoint clone created.
- Next: checkpoint restore test, Scrum/security documentation,
  README evidence, record 5-minute demo, submit both assignments.
- Blocked: OpenTofu app/database deployment in k3s and Prometheus
  not restored; checkpoint restore not yet tested.

## Sprint review (Week 14)

Review material, available through PR #1:
- Pipeline: generate → validate (6/6 PASS) → analyze → 3 CSVs + 3 charts → report.
- Findings: 102.9 tickets/weekday, 50.4% at 10:00 and 13:00,
  trend +15.51/week (p = 0.002), Network median 7.14h vs Logins 1.22h
  (p < 0.001), staffing 7–9 agents conditional on handling time.
- Governance: 18 controls, 8 risks, evidence script, CI with
  pipeline + validation + pip-audit + Bandit SAST + SBOM generation.
- Environment: Ubuntu/k3s verified, checkpoint clone created,
  restore test outstanding.
- Reviewer: course instructor, via PR #1. No approval recorded yet.

## Retrospective

Full retrospective: [final-sprint-retrospective.md](final-sprint-retrospective.md)

- Keep: repeatable one-command pipeline, fixed seed, selective
  evidence commits, honest pending/gap documentation.
- Improve: check VM clock and authentication on day one, test
  checkpoint restore immediately after creating it, add security
  scanning to CI from the first push, record the demo earlier.
- Next sprint, if there were one: restore the OpenTofu deployment
  and Prometheus in k3s, run the checkpoint restore test, measure
  real handling time, and re-run the pipeline on real data.
