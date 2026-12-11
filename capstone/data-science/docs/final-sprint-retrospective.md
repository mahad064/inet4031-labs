# Final Sprint Retrospective

**Sprint:** Final (Weeks 11–14)
**Date:** 2026-12-10 (draft — update after Week 13 rebuild and Week 14 presentation)
**Scrum Master:** Abdulaahi Mahad (solo, Local VM)

## Sprint Goals

- Dataset of at least 10,000 rows covering at least 90 days, with a category per row and a resolution time per closed row — **met: 10,000 rows, 119 days**
- Weekly volume, time-to-resolve, and busiest-category CSVs, each reproducible from one command — **met: `bash run_pipeline.sh`**
- At least three labeled PNG charts — **met**
- At least one statistical check with a number and a plain-English interpretation — **met: trend slope 15.51/week, p = 0.002; Mann-Whitney U p < 0.001**
- Report of two pages or less ending in a staffing recommendation — **met: 7–9 agents**

## What Went Well

- The generator design matched the track guidance exactly, so the planted
  signals (weekday peaks, growth, category resolution scales) were recovered
  cleanly by the analysis.
- One-command pipeline worked first time in this workspace, and outputs
  are reproducible from seed 4031.

## What Could Improve

- The official track repo contains no code or data, so the whole pipeline
  had to be built from scratch — that took most of Week 11.
- Environment checkpoint and rebuild could not be run in this workspace
  (no kubectl / k3s / Postgres here), so those remain pending on the VM.

## Process Change for Next Sprint

Write the QA test cases before the code, and run the environment
checkpoint on day one — do not leave VM-only checks to the end.

## Blockers Encountered and Resolved

- No kubectl / k3s / psql in this workspace: resolved by documenting
  them as NOT RUN and testing the dataset pipeline locally instead.
  The VM run is still required.
- Mann-Whitney p-value underflows to 0.0: resolved by reporting p < 0.001.

## Metrics Achieved

- Rows analyzed: 10,000; date range: 119 days
- Percent of rows with a category / closed rows with a resolution time: 100% / 100%
- Median and 90th percentile time to resolve (overall): 3.07h / 11.52h
- Busiest category and its share: Scanners and handhelds, 26.9%
- Trend slope and p-value: 15.51 incidents/week / p = 0.002
- Recommended staffing: 7–9 agents (current: 6)
- Seconds to regenerate all outputs from one command: ~4 seconds in this workspace

## Team Communication During Sprint

Solo Local VM project. Communication is via GitHub PR review, not team
standups. No meetings were invented for this record.

## Decisions Made This Sprint

- Categories and resolution times: extend the generator in our own copy,
  derive category from title, plant lognormal resolution scales per category.
- Statistic: medians and p90, not means, because resolution times are skewed;
  Mann-Whitney U, not a t-test, for the same reason.
- Staffing: conditional range 7–9 agents, depending on measured handling
  time (20 min → 6.1 agents, 30 min → 9.1 agents), not a single proven number.

## Team Contributions

| Role | Name | Primary Contribution |
|---|---|---|
| Scrum Master | Abdulaahi Mahad | Backlog, QA, report |
| System Admin | Abdulaahi Mahad | Environment, venv, tool versions |
| Developer | Abdulaahi Mahad | Generator, analysis pipeline, charts |
| QA | Abdulaahi Mahad | Test cases, QA report |

## Individual Reflection (Local VM only)

1. **What did you build?** A repeatable pipeline from synthetic tickets
   to CSVs, PNG charts, statistics, and a two-page staffing report, with
   a RUNBOOK, ARCHITECTURE, QA report, and rebuild gap log.
2. **What surprised you?** How much the staffing answer depends on the
   handling-time assumption — 20 vs 30 minutes flips the answer from
   "6 agents are enough" to "need 9". The data alone cannot decide it.
3. **What would you do next?** Measure real handling time, run the
   environment checkpoint and Week 13 rebuild on a fresh VM, and
   re-run the pipeline there.
4. **Which success criteria did you not meet, and why?** All five
   criteria are met in this workspace for the dataset pipeline.
   The environment checkpoint, rebuild, and discussion answers are
   still pending — they need the VM and the Google Doc, not more analysis.
