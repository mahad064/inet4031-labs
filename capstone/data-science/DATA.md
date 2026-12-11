# DATA.md — How categories and resolution times were obtained

## The problem with the original data

The `incidents` / `tickets` table has only `id`, `title`, `status`,
`description`, and `created_at`. There is no category column and no
resolved time. Week 10's 10,000 `Seeded ticket` rows span about a week
and have no categories, so they cannot meet criterion 1 on their own.

## The choice made here

Extend the generator in our own copy (`generate_tickets.py`, under
`capstone/data-science/`), so it also writes realistic categories and
resolved times. Categories are **derived from the title**: each category
has its own list of titles, so the title hints at the category.

No real customer or employee data is used. All data is synthetic.
Elena Brandt (Compliance Officer) requires that any data shared contains
no real personal data — this dataset meets that, by construction.

## What was planted (assumptions, not findings)

- 10,000 rows, fixed seed 4031, 120 days from 2026-07-01, 119-day span
- Categories: Scanners and handhelds (27%), Dispatch application (24%),
  Printers and labels (19%), Logins and access (18%), Network (12%)
  — weights in the generator, not measured shares
- More tickets on weekdays and in working hours (08, 10, 13, 15),
  and slight growth over time — so a volume trend will appear by design
- Resolution times skewed (lognormal): most close in a few hours,
  a few take days. Typical scale by category: Network 7.0h, Dispatch 5.5h,
  Scanners 3.0h, Printers 2.0h, Logins 1.2h
- Older tickets are mostly closed (90%); recent tickets are more likely
  open / in progress — like a real queue

## What this means for the analysis

- A volume trend, weekday/hour peaks, and category resolution differences
  are **planted signals the analysis should recover**, not discoveries
  about real Harborlight operations.
- Synthetic data **cannot prove Harborlight needs more staff**.
- Resolution time is how long an incident stays open, not how long an
  agent works on it. Any staffing number needs a handling-time assumption,
  stated in `report.md`.

## How to run it

From `capstone/data-science/`:

```bash
bash run_pipeline.sh
```

That runs `generate_tickets.py` (writes `output/tickets.csv` and
`output/data_quality.csv`) and then `analyze.py` (writes the three
analysis CSVs, three PNG charts, and `output/stats.txt`).

## Analysis outside the database

Week 11 analysis uses the local CSV only, without altering the existing
PostgreSQL database or Kubernetes cluster. That is permitted by the
track's Local VM guidance when documented here. It does not replace the
required environment checkpoint or later pipeline work.
