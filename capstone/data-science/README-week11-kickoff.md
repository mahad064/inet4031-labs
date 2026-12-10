# INET 4031 — Week 11 Kickoff: Applied Data Science

**Track selected:** Applied Data Science — `capstone/data-science`
**Repository:** https://github.com/mahad064/inet4031-labs
**Branch for this work:** `week11-kickoff`
**Date:** 2026-12-09

## 1. Business problem

Harborlight Logistics runs a fictional Support Desk with six agents.
This capstone explores incident volume, incident categories, and
resolution time to support a later staffing recommendation.

That recommendation is the Week 14 deliverable. Week 11 does **not**
make it yet. Week 11 establishes a reproducible, documented, and
checkable starting point.

**Critical limits — do not overclaim:**
- All tickets are synthetic. No real customer or employee information is used.
- The generator deliberately models higher weekday and work-hour volume
  and slight growth over time. Those trends are assumptions built into
  the fake data, not discoveries about real Harborlight operations.
- Resolution durations are skewed, with different typical durations
  across categories.
- Synthetic data **cannot prove Harborlight needs more staff**.
- Any later staffing recommendation must state assumed agent handling
  time and distinguish ticket resolution time from human working time.

## 2. Dataset — what is already in the repo

- Generator: `capstone/data-science/generate_tickets.py`
  - Python standard library only, fixed random seed `4031`
  - 10,000 records, 120-day window beginning 2026-07-01
  - Writes `output/tickets.csv` and `output/data_quality.csv`
- Verified in the existing outputs:
  - `total_rows`: 10,000
  - `closed_rows`: 8,774 — `open_rows`: 503 — `in_progress_rows`: 723
  - Date span: 119 days
  - Fields: `id, title, description, category, status, created_at, resolved_at, resolution_hours`
- Five categories:
  - Scanners and handhelds
  - Dispatch application
  - Printers and labels
  - Logins and access
  - Network
- Titles correspond to those categories. Recent tickets are more likely
  to remain unresolved, by design.

Week 11 dataset work is from a local CSV, without altering the existing
PostgreSQL database or Kubernetes cluster. That is permitted by the
track's Local VM guidance when documented here. It does not replace the
required environment checkpoint or later pipeline work.

## 3. What Week 11 delivers

| # | Deliverable | File in this package |
|---|---|---|
| 1 | Kickoff structure and README | This file |
| 2 | Control matrix — 18 controls | `docs/control-matrix.md` + `docs/control-matrix.csv` |
| 3 | Risk register — before / after remediation | `docs/risk-register.md` + `docs/risk-register.csv` |
| 4 | Repeatable evidence collection script | `scripts/collect-evidence.sh` |
| 5 | Environment checkpoint template | `docs/environment-checkpoint.md` |
| 6 | Push / PR checklist for your Ubuntu/k3s VM | `WEEK11-CHECKLIST.md` |
| 7 | Tool list | `docs/tools.md` |

Copy these files into the repo under `capstone/data-science/` on your
VM, preserving the relative paths below:

```
capstone/data-science/
  README.md                  (existing — do not overwrite, see §6)
  DATA.md                    (existing)
  generate_tickets.py        (existing)
  docs/
    qa-report-final.md       (existing — update only after running checks)
    control-matrix.md        (new)
    control-matrix.csv       (new)
    risk-register.md         (new)
    risk-register.csv        (new)
    environment-checkpoint.md (new — fill in on VM)
    tools.md                 (new)
  scripts/
    collect-evidence.sh      (new)
  evidence/
    <timestamp>/             (created by the script, do not hand-edit)
```

## 4. Environment — how to run it

On your Ubuntu/k3s VM, from the repo root:

```bash
git checkout -b week11-kickoff
# copy the files from this package into capstone/data-science/
cd capstone/data-science
python3 generate_tickets.py
bash scripts/collect-evidence.sh
bash scripts/collect-evidence.sh --regenerate
```

`collect-evidence.sh` without flags verifies the existing outputs and
records versions, git state, hashes, and infrastructure checks.
With `--regenerate` it runs the generator twice and compares hashes
to prove determinism. It never writes secrets and never alters
PostgreSQL or Kubernetes — it only reads status when those tools
are present, and records `NOT RUN` when they are not.

Fill in `docs/environment-checkpoint.md` from the script output.
Do not claim Postgres, Kubernetes, or Prometheus checks passed until
you have run them on the VM.

## 5. Tools installed / required

See `docs/tools.md`. In Week 11 the data-science track needs only
Python 3 (standard library), Git, and the evidence script's helpers
(`sha256sum`, `wc`, `date`). `kubectl`, `k3s`, `psql`, and `curl`
are recorded if present for the checkpoint, and marked `NOT INSTALLED`
if absent — that is evidence, not a failure of the dataset work.

No new Python packages are required in Week 11. If a package is added
later, pin it and record it in `docs/tools.md`.

## 6. How to submit

1. On your VM, create the branch, copy in these files, run the
   evidence script, and fill in the checkpoint.
2. Commit and push `week11-kickoff`, then open a pull request to `main`.
3. In the PR description, link the evidence folder for that run and
   state which checks are `PASS`, `TODO`, or `NOT RUN`.
4. Submit the PR link through the assignment Start Assignment /
   Submissions tab by the deadline.

Full step-by-step: `WEEK11-CHECKLIST.md`.

## 7. What happens in Weeks 12–14

- Week 12: analysis — volume by weekday/hour/category, resolution-time
  distributions, data-quality findings, with assumptions stated.
- Week 13: staffing model — handling-time assumptions, sensitivity
  analysis, risks from the register re-scored after mitigation.
- Week 14: final presentation and demonstration, using the same
  evidence folder structure so every claim can be traced to a run.
