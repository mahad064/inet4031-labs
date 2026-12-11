# Week 12–13 Analysis — Grounding for Week 14 Final (Harborlight Logistics, synthetic only)

Computed 2026-12-10 from a fresh clone of mahad064/inet4031-labs,
`capstone/data-science/output/tickets.csv` (10,000 rows, seed 4031).
These are the verified numbers to use in the Week 14 slides. Do not
replace them with rounded guesses.

## Volume
- Total: 10,000 tickets over 120 days, 2026-07-01 to 2026-10-28 (119-day span)
- Average: 83.3 tickets/day overall; 102.9 tickets/weekday (8,848 weekday / 86 weekdays), 33.9/weekend day (1,152 / 34)
- Weekday share: 88.5% of tickets; weekend: 11.5%
- By weekday (Mon=0): Mon 1,717, Tue 1,801, Wed 1,847, Thu 1,799, Fri 1,684, Sat 561, Sun 591 — fairly flat Mon–Fri, not a single peak day
- By hour: 08:00 1,840, 10:00 2,469, 13:00 2,567, 15:00 1,816, 19:00 888, 23:00 420. Peak is 10:00 + 13:00 = 5,036 (50.4%)
- By month: Jul 2,124 (68.5/day), Aug 2,312, Sep 2,701, Oct 2,863 (102.3/day to Oct 28) — growth is MODELLED in the generator, not a discovery

## Categories (share)
- Scanners and handhelds: 2,692 (26.9%)
- Dispatch application: 2,364 (23.6%)
- Printers and labels: 1,884 (18.8%)
- Logins and access: 1,865 (18.7%)
- Network: 1,195 (12.0%)

## Status
- Closed 8,774 (87.7%), in progress 723 (7.2%), open 503 (5.0%)
- Unresolved total: 1,226 (12.3%). Recent tickets are more likely unresolved by design — Oct has 511 unresolved vs Jul 221.
- Closed rate by category is similar: Dispatch 87.8%, Logins 86.3%, Network 88.8%, Printers 88.1%, Scanners 88.0%

## Resolution time (closed tickets only, n=8,774) — NOT handling time
- Overall: mean 5.10h, median 3.07h, p90 11.52h, max 100.86h — skewed, use median
- Network: mean 10.09h, median 7.14h, p90 20.76h (slowest)
- Dispatch application: mean 7.85h, median 5.63h, p90 16.43h
- Scanners and handhelds: mean 4.32h, median 2.99h, p90 9.36h
- Printers and labels: mean 2.89h, median 2.05h, p90 5.98h
- Logins and access: mean 1.70h, median 1.22h, p90 3.46h (fastest)
- Category scales are MODELLED in the generator (Network 7.0x, Dispatch 5.5x, etc.)

## Staffing model — sensitivity to handling-time assumption (Week 13)
Resolution time is NOT human handling time. No handling time is in the data.
Assume a handling time per ticket and test it:

Weekday load = 102.9 tickets/weekday. Capacity with 6 agents × 7.5h = 45.0 agent-hours/weekday.
- 15 min/ticket: 25.7 agent-hours/weekday — fits, ~3.4 FTE equivalent
- 20 min/ticket: 34.3 agent-hours/weekday — fits, ~4.6 FTE equivalent
- 30 min/ticket: 51.4 agent-hours/weekday — EXCEEDS 45h capacity, ~6.9 FTE equivalent
- 45 min/ticket: 77.2 agent-hours/weekday — well over, ~10.3 FTE equivalent

Conclusion to state in Week 14: the staffing answer flips entirely on the
handling-time assumption. Synthetic data CANNOT prove Harborlight needs
more staff. The recommendation must be conditional: measure real handling
time first; if it is ~30 min or more on weekdays, 6 agents are not enough
at peak; if it is ~20 min or less, they are. Do not present any single
headcount as proven.

## Controls / risks carried into Week 14
- PR #1 (2026-12-10, open, mergeable, commit 32062ea) is the authoritative Week 11 submission, NOT the earlier local package. Use PR #1 numbers in the final slides:
  - Control matrix: 18 controls, IDs C01–C18, ALL Pending verification — no infrastructure pass asserted
  - Risk register: 8 risks (R01–R08), NOT 12. Baseline scores: R01 15, R02 16, R03 12, R04 12, R05 15, R06 12, R07 12, R08 20. Target after scores: R01 5, R02 4, R03 4, R04 8, R05 5, R06 8, R07 3, R08 10. Highest target residual is 10 (R08, misleading staffing recommendation), NOT 8.
  - Scoring in PR: 1–5 low, 6–12 medium, 15–25 high. After scores are TARGETS / expected residual, conditional on successful remediation — actual residual risks remain unverified.
  - PR files: WEEK11.md, docs/control-matrix.md, docs/risk-register.md, docs/environment-checkpoint.md, scripts/collect-evidence.sh (shorter, status.tsv version), scripts/validate.py, .gitignore (.venv/, evidence/, __pycache__/, .env, *.pem, *.key)
  - PR evidence script tested here: validate.py PASS (6 checks), reproducibility PASS, kubectl exit 127 (not installed), web/Prometheus/database SKIPPED. VM execution, checkpoint, CI/CD and Scrum records remain pending.
- Earlier local package (12 risks, highest residual 8, DS-01–DS-18) is superseded for the final deck — do NOT use those numbers.
