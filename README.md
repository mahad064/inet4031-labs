# INET 4031 — Challenge Demo / Week 11 Kickoff: Applied Data Science

**Author:** Abdulaahi Mahad (GitHub: mahad064)
**Course:** INET 4031, Fall 2026
**Track:** Applied Data Science
**Repo:** https://github.com/mahad064/inet4031-labs
**Branch for this work:** `week11-kickoff`
**Existing PR:** https://github.com/mahad064/inet4031-labs/pull/1 — open, mergeable, commit 32062ea
**Challenge Demo assignment:** Canvas, due Sun Dec 13, 2026, 11:59pm, 150 points — NOT submitted yet
**Track repo (specification only):** https://github.com/INET4031-Labs/inet4031-track-data-science

This package is push-ready. Copy it into a clone of `mahad064/inet4031-labs`
on the `week11-kickoff` branch, preserving paths, then commit and push.
Do NOT push to `main` directly. Do NOT submit anything to Canvas until
the VM checkpoint and CI steps below have actually been run.

## Business problem

Harborlight Logistics runs a fictional Support Desk with six agents.
Dana Okafor, Director of Operations, must decide before the next
quarterly business review how many support agents to staff, on which
shifts, and which incident categories drive the load. Priya Nair, Head
of Support Desk, says agents are drowning. Sam Whitfield (Platform Team)
is the technical contact. Elena Brandt (Compliance Officer) requires
that any data shared contains no real personal data.

All data in this package is synthetic. No real customer or employee
information is used.

## What this package contains

```
README.md                          this file
PR_DESCRIPTION.md                  text to use for the pull request
CANVAS_SUBMISSION.txt              exact link + note to submit to Canvas
CHECKLIST.md                       each Challenge Demo step -> file(s)
.gitignore                         .venv/, evidence/, __pycache__/, .env, *.pem, *.key
.github/workflows/ci.yml          pipeline check (proposed, NOT RUN on GitHub yet)
capstone/data-science/
  generate_tickets.py              synthetic data, seed 4031, 10,000 rows, 119 days
  analyze.py                       pandas / matplotlib / scipy, one run, all outputs
  run_pipeline.sh                  one command: generate + analyse
  report.md                        Dana-facing, ~576 words, staffing 7-9 agents
  DATA.md                          data decision, planted signals, limits
  RUNBOOK.md                       operate, check, recover
  ARCHITECTURE.md                  Mermaid diagram + what changed and why
  TOOL-VERSIONS.txt                versions actually used
  requirements.txt                 pandas==2.1.4, matplotlib==3.6.3, scipy==1.11.4
  REBUILD-GAPS.md                  gaps found + expected on a fresh VM
  WEEK11.md                        kickoff (PR #1 version)
  README-week11-kickoff.md         kickoff detail, limits, how to submit
  WEEK11-CHECKLIST.md              VM step-by-step (12-risk error corrected to 8)
  docs/
    control-matrix.md/.csv         18 controls, C01-C18, all Pending verification
    risk-register.md/.csv          8 risks, R01-R08, before / target after
    environment-checkpoint.md      checkpoint procedure — NOT RUN, template only
    tools.md                       Week 11 tools
    scrum.md                       solo Scrum plan (no meetings invented)
    testing-evidence.md            actual tests run here, 2026-12-10
    week14-analysis.md             verified numbers for the Week 14 slides
    qa-report-final.md             QA cases TC-01 to TC-07
    final-sprint-retrospective.md  retrospective + Individual Reflection
  scripts/
    collect-evidence.sh            repeatable evidence, verify-only + --regenerate
    collect-evidence-pr1.sh        PR #1 short version (status.tsv)
    validate.py                    6 dataset checks
  output/
    tickets.csv, data_quality.csv, weekly_volume.csv,
    resolution_by_category.csv, category_ranking.csv,
    volume_trend.png, resolution_distribution.png,
    busiest_categories.png, stats.txt
```

The Week 14 final deck (9 slides, official track only) and its speaker
notes are a separate deliverable, not copied into this package:
`~/workspace/file-versions/inet4031-official-final/v1/tree/inet4031-official-final.pptx`
and `~/workspace/your_files/inet4031-official-final/inet4031-official-final-speaker-notes.md`

## How to run this

From `capstone/data-science/`:

```bash
python3 -m venv ~/data-science-venv
~/data-science-venv/bin/pip install -r requirements.txt
bash run_pipeline.sh
```

That regenerates everything in `output/`. Verified in this workspace
2026-12-10: pipeline exit 0, 10,000 rows, 119 days, closed 8,774 /
open 503 / in progress 723, trend slope 15.51/week p = 0.002,
Network median 7.14h vs Logins 1.22h, Mann-Whitney U p < 0.001.

Evidence scripts, also verified here 2026-12-10:

```bash
python3 scripts/validate.py          # 6/6 PASS
bash scripts/collect-evidence.sh              # verify-only, PASS
bash scripts/collect-evidence.sh --regenerate # determinism PASS
bash scripts/collect-evidence-pr1.sh          # validate 0, reproducibility 0;
                                              # kubectl 127, web/prometheus/database SKIPPED
```

Evidence folders are excluded by `.gitignore` and are not in this
package; their results are recorded in `docs/testing-evidence.md`.

## What to submit

1. Push this package to the `week11-kickoff` branch of
   https://github.com/mahad064/inet4031-labs and open / update the
   pull request (PR #1 is already open — do not open a second PR).
   Use `PR_DESCRIPTION.md`.
2. Submit to Canvas (Challenge Demo, due Dec 13, 2026, 11:59pm):
   see `CANVAS_SUBMISSION.txt` — the link to submit is
   https://github.com/mahad064/inet4031-labs/tree/main/capstone/data-science
   (after the PR is merged; before merge, submit the PR link
   https://github.com/mahad064/inet4031-labs/pull/1 instead).
3. Week 14: present the final deck and demonstrate the pipeline
   with `bash run_pipeline.sh`.

## Honest pending status — do not claim these passed

- VM environment checkpoint (web health, kubectl nodes/pods,
  PostgreSQL SELECT 1, Prometheus `up`) — NOT RUN here.
  kubectl / k3s / psql are NOT INSTALLED in this workspace.
- Week 13 rebuild on a fresh VirtualBox VM — NOT RUN.
- CI run on GitHub Actions — proposed, NOT RUN.
- Discussion answers in the Google Doc — pending.
- Scrum records beyond the template in `docs/scrum.md` — not held.

## Limits — do not overclaim

- Synthetic data **cannot prove** Harborlight needs more staff.
  The recommendation is a conditional range (7–9 agents), not a
  proven headcount.
- Resolution time is **not** handling time. Resolution is how long
  an incident stays open; handling time is assumed, not measured.
  The staffing answer flips on that assumption (20 min -> 6.1 agents,
  30 min -> 9.1 agents).
- Report the Mann-Whitney p-value as p < 0.001, not p = 0.
  Scipy underflows to 0.0.
- Weekday/hour peaks, growth, and category resolution scales were
  planted in the generator. They are not discoveries about real
  Harborlight operations.

## Corrections made in this package (vs older local files)

- Author name corrected everywhere to **Abdulaahi Mahad**
  (older files used the wrong spelling).
- Control matrix and risk register use the **PR #1 version as
  authoritative**: 18 controls C01–C18, all Pending verification;
  8 risks R01–R08 with target residual scores (highest target 10,
  R08). The older local version (12 risks, DS-01–DS-18, highest
  residual 8) is superseded — do not use those numbers.
- `WEEK11-CHECKLIST.md` step 6 corrected from "12 risks" to
  "8 risks (PR #1)".
