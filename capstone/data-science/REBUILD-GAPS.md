# REBUILD-GAPS.md

**Status: Week 13 rebuild NOT YET RUN on a fresh VM.**
This log lists gaps found so far in this workspace, and the gaps a
fresh-VM rebuild is expected to find. Do not mark a gap fixed until
the rebuild run proves it.

## Gaps found in this workspace (2026-12-10)

| # | Gap | Fix |
|---|---|---|
| 1 | The official track repo has no generator, no data, and no pipeline — only a README and two doc templates. A fresh clone cannot produce any output on its own. | This project adds `generate_tickets.py`, `analyze.py`, and `run_pipeline.sh` under `capstone/data-science/`. |
| 2 | `pandas` / `matplotlib` / `scipy` versions were not recorded anywhere in the track repo. | Added `requirements.txt` (pinned) and `TOOL-VERSIONS.txt`. |
| 3 | The Mann-Whitney U p-value underflows to 0.0 in scipy for this data. Reporting "p = 0" would be wrong. | Report it as p < 0.001 in `report.md` and `stats.txt` plain-English text. |
| 4 | First and last weeks in `weekly_volume.csv` are partial weeks (251 and 397 incidents). A trend chart that does not say so misleads. | Noted in `report.md` §2. |

## Gaps expected on a fresh VM rebuild (to test in Week 13)

- Database starts empty on a new VM; the seed / generator command and
  row counts before/after must be in the README (they are, in RUNBOOK.md).
- Analysis depends on `output/tickets.csv` — it is committed / regenerated
  by `run_pipeline.sh`, not exported by hand.
- Prometheus history does not exist on a fresh cluster, so any
  Prometheus comparison cannot be reproduced without an export.
- Local VM: generated rows were not loaded into the VM database in
  Week 11 (analysis is CSV-only, documented in DATA.md). If a later
  week loads them, the load command and backup must be recorded.
- Environment checkpoint (web health, kubectl nodes/pods, Prometheus `up`)
  has not been run on a VM yet — it is NOT RUN, not PASS.

## How to log a new gap

Date, step that failed, exact command, what the README forgot,
fix (by pull request), and re-test date.
