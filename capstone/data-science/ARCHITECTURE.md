# ARCHITECTURE — Applied Data Science, Harborlight Logistics

## Diagram

```mermaid
flowchart LR
    GEN[generate_tickets.py<br/>seed 4031, 10,000 rows] --> CSV[output/tickets.csv<br/>+ data_quality.csv]
    CSV --> ANA[analyze.py<br/>pandas, matplotlib, scipy]
    ANA --> OUT1[output/weekly_volume.csv<br/>output/resolution_by_category.csv<br/>output/category_ranking.csv]
    ANA --> OUT2[output/*.png<br/>volume, resolution, categories]
    ANA --> OUT3[output/stats.txt<br/>trend + Mann-Whitney U]
    OUT1 --> REP[report.md<br/>staffing 7-9 agents]
    OUT2 --> REP
    OUT3 --> REP
    subgraph VM[Local VM - Ubuntu, k3s]
        GEN
        ANA
    end
    DB[(Course Postgres<br/>tickets table - read only<br/>in Week 11, not altered)]
    PROM[Prometheus<br/>up metric - checked<br/>separately, not in pipeline]
```

## What we changed and why

- **New generator under `capstone/data-science/`:** the original
  tickets table has no category and no resolved time. The generator
  writes both, with planted weekday/hour volume, growth, and category
  resolution scales, so criterion 1 can be met and the analysis has
  a signal to recover. Documented in `DATA.md`.
- **New analysis script (`analyze.py`):** one script, pandas +
  matplotlib (Agg backend, no display) + scipy, produces all three
  analysis CSVs, three PNGs, and `stats.txt` in one run.
- **New one-command pipeline (`run_pipeline.sh`):** generate + analyse,
  so a rebuild is `bash run_pipeline.sh` and nothing else.
- **No new services, no new ports, no new paid services.** Analysis
  runs on the host from the venv and exits. Nothing is deployed to
  the cluster. Memory budget: analysis is seconds, well under 512Mi.

## Components

| Component | Where | Purpose |
|---|---|---|
| Generator | `generate_tickets.py` | Synthetic data, seed 4031 |
| Analysis | `analyze.py` | Aggregations, charts, statistics |
| Pipeline | `run_pipeline.sh` | One command, stages 1–7 |
| Report | `report.md` | Dana-facing, ≤2 pages |
| Docs | `DATA.md`, `RUNBOOK.md`, this file | Decisions, operations, design |
| Evidence | `output/`, `docs/qa-report-final.md` | Data quality, QA cases |
