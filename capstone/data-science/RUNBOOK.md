# RUNBOOK — Applied Data Science, Harborlight Logistics

## What this is
Repeatable pipeline from synthetic incident data to CSVs, PNG charts,
statistics, and a staffing report. Local VM, individual.

## How to run it (one command)
From `capstone/data-science/`:
```bash
bash run_pipeline.sh
```
That runs `generate_tickets.py`, then `analyze.py`. Outputs land in `output/`.

## How to check it worked
```bash
ls output/
cat output/data_quality.csv
cat output/stats.txt
python3 scripts/validate.py   # if present in your repo copy; otherwise use the checks below
```
Expected: total_rows 10000, date_span_days 119, closed 8774, open 503,
in_progress 723, missing_category 0. Three analysis CSVs and three PNGs
present. `stats.txt` shows trend slope 15.51/week, p = 0.002, and
Network vs Logins p < 0.001.

## How to operate it
- Re-run the pipeline any time; the generator uses fixed seed 4031, so
  outputs are byte-for-byte reproducible. Run it twice and compare hashes
  to prove it: `sha256sum output/tickets.csv` before and after.
- Do not hand-edit files in `output/` — re-run the pipeline instead.
- Do not load generated rows into the course database by hand without
  backing up first (see track README, Local VM notes).

## How to recover it
- If `output/` is deleted, re-run `bash run_pipeline.sh` — everything regenerates.
- If the venv is lost, rebuild it: `python3 -m venv ~/data-science-venv`
  then `~/data-science-venv/bin/pip install -r requirements.txt`.
- If a tool is missing, see `TOOL-VERSIONS.txt` and the track README
  Tools Available table. Record the version you actually used.

## What is NOT in this pipeline
- No database writes, no Kubernetes changes, no Prometheus changes.
- Prometheus history does not exist on a fresh cluster, so any
  Prometheus comparison cannot be reproduced without an export.
- The environment checkpoint (web health, `kubectl get nodes/pods`,
  Prometheus `up`) must be run on the VM and saved separately — see
  `docs/qa-report-final.md`. Do not claim it passed until you ran it.
