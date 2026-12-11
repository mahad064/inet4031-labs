# QA Report: Final Sprint, Applied Data Science

| | |
|---|---|
| **Section** | Local VM |
| **Test author(s)** | Abdulaahi Mahad (mahad064) |
| **Tester** | Abdulaahi Mahad (Local VM: author and tester) |
| **Commit tested** | Official track repo b4e0ba1 + this project, run 2026-12-10 in this workspace |
| **Dates** | Cases written: 2026-12-10. Cases run: 2026-12-10. Re-run on rebuilt VM: pending Week 13 |

## Test Cases

### TC-01: Dataset meets criterion 1
| Field | Value |
|---|---|
| Criterion | 1 |
| Type | Positive |
| Steps | `bash run_pipeline.sh`, then `cat output/data_quality.csv` |
| Expected | At least 10,000 rows, at least 90 days, a category for every row, a resolution time for every closed row |
| Actual | total_rows 10000, date_span_days 119, missing_category 0, closed_missing_resolution 0 (closed 8774, open 503, in_progress 723) |
| Status | Pass |
| Run on | This workspace, 2026-12-10; rebuilt VM: pending |

### TC-02: One command regenerates all outputs
| Field | Value |
|---|---|
| Criterion | 2 |
| Type | Positive / Rebuild |
| Steps | Delete `output/`, run `bash run_pipeline.sh`, list the folder |
| Expected | All three CSVs and three PNGs come back; row counts match `data_quality.csv` |
| Actual | Ran pipeline from scratch in this workspace: weekly_volume.csv (18 weeks), resolution_by_category.csv, category_ranking.csv, volume_trend.png, resolution_distribution.png, busiest_categories.png, stats.txt — all present. Generator seed 4031, outputs reproducible. |
| Status | Pass |
| Run on | This workspace, 2026-12-10; rebuilt VM: pending |

### TC-03: Charts are labelled
| Field | Value |
|---|---|
| Criterion | 3 |
| Type | Positive |
| Steps | Open the three PNGs in `output/` |
| Expected | Each has a title, labelled axes, and units |
| Actual | volume_trend.png: title, "Week starting (date)", "Incidents per week (count)". resolution_distribution.png: title, "Resolution time (hours)", category axis. busiest_categories.png: title, "Category", "Incidents (count)". |
| Status | Pass |
| Run on | This workspace, 2026-12-10 |

### TC-04: Statistical check with a number
| Field | Value |
|---|---|
| Criterion | 4 |
| Type | Positive |
| Steps | `cat output/stats.txt` |
| Expected | At least one statistical check backed by a number, with a plain-English sentence |
| Actual | Trend slope 15.51 incidents/week, p = 0.002. Mann-Whitney U Network vs Logins, U = 1596463, p < 0.001, medians 7.14h vs 1.22h. Both with plain-English sentences, and both flagged as planted signals. |
| Status | Pass |
| Run on | This workspace, 2026-12-10 |

### TC-05: Report ends in a staffing recommendation
| Field | Value |
|---|---|
| Criterion | 5 |
| Type | Positive |
| Steps | Read `report.md` |
| Expected | Two pages or less, ends in a concrete staffing recommendation with assumptions stated, readable by Dana without opening any other file |
| Actual | Report is ~1.5 pages, ends with 7–9 agents on weekdays, extra cover 10:00–15:00 and Network/Dispatch, with handling-time arithmetic and 20% growth case shown. Assumptions and synthetic-data limits stated. |
| Status | Pass |
| Run on | This workspace, 2026-12-10 |

### TC-06: Negative test — bad data must fail
| Field | Value |
|---|---|
| Criterion | 1 |
| Type | Negative (must fail) |
| Steps | Generator asserts: ≥10,000 rows, span ≥90 days, every ticket has a category, every closed ticket has resolution. `analyze.py` would fail on a missing `tickets.csv`. |
| Expected | A run with bad data fails instead of writing partial outputs |
| Actual | Assertions are in `generate_tickets.py`. Not yet triggered by a deliberate bad-data run — run one on the VM and record it here. |
| Status | Blocked — deliberate failure run pending |
| Run on | This workspace: code review only |

### TC-07: Environment checkpoint
| Field | Value |
|---|---|
| Criterion | Prerequisites / Environment Checkpoint |
| Type | Positive |
| Steps | Web health, `kubectl get nodes`, `kubectl get pods -A`, Prometheus `up` via port-forward + `pq.sh` |
| Expected | App healthy, nodes/pods healthy, Prometheus targets `-> 1` |
| Actual | NOT RUN in this workspace — kubectl / k3s / psql not installed here. Must run on the Ubuntu/k3s VM. |
| Status | Blocked — VM run pending |
| Run on | VM: pending |

## Success Criteria Verification

| Criterion | Evidence | Test case(s) | Met? |
|---|---|---|---|
| 1. 10,000+ rows over 90+ days, a category for every row and a resolution time for every closed row | `output/data_quality.csv`, `DATA.md` | TC-01 | Yes |
| 2. Three analysis CSVs from one command | `output/weekly_volume.csv`, `output/resolution_by_category.csv`, `output/category_ranking.csv` | TC-02 | Yes |
| 3. Three PNG charts with title, labelled axes, and units | `output/*.png` | TC-03 | Yes |
| 4. One statistical check with a number and a plain-English sentence | `output/stats.txt`, `report.md` | TC-04 | Yes |
| 5. Staffing recommendation in `report.md` (two pages or less) with stated assumptions | `report.md` | TC-05 | Yes |

## Rebuild Verification (Week 13)

| Check | Result |
|---|---|
| Rebuild date and VM | Pending — new VirtualBox VM, Week 13 |
| Started from commit | Pending |
| Proof of life: one command regenerates every CSV and PNG; row counts match `data_quality.csv` | Pending |
| Gaps logged in `REBUILD-GAPS.md` and fixed by pull request | 4 gaps found in this workspace, 0 fixed by PR yet |
| All test cases above re-run on the rebuilt VM | No — pending |

## Deliverables Verification

- [x] Implementation committed under `capstone/data-science/` — in this package, to be committed via PR
- [x] `RUNBOOK.md`
- [x] `TOOL-VERSIONS.txt` and `requirements.txt`
- [x] `ARCHITECTURE.md` with a diagram
- [x] "How to run this" section in the top-level README — see project README.md
- [ ] `REBUILD-GAPS.md` from the Week 13 rebuild — gaps listed, rebuild not yet run
- [x] This QA report, with cases run (TC-06 and TC-07 blocked, stated honestly)
- [x] `docs/final-sprint-retrospective.md` with Individual Reflection
- [ ] Discussion answers in the Google Doc — pending
- [x] `data_quality.csv`, three analysis CSVs, and PNG charts under `output/`
- [x] `report.md`
- [x] `DATA.md`
- [x] Script(s) that regenerate every output from one command — `run_pipeline.sh`

## Sign-Off

**Overall status:** Met with documented exceptions

**Exceptions:** TC-06 deliberate failure run pending; TC-07 environment
checkpoint pending on the VM; Week 13 rebuild pending; discussion answers pending.
No criterion is claimed met without evidence.

## Addendum — Challenge Demo re-run, 2026-12-10

Package assembled at `~/workspace/inet4031-challenge-demo/`, author
name corrected to Abdulaahi Mahad. Pipeline re-run in that package:
exit 0, 10,000 rows, 119 days, trend slope 15.51/week p = 0.002,
Network vs Logins p < 0.001 — numbers match the report.
`scripts/validate.py` 6/6 PASS. `scripts/collect-evidence.sh`
verify-only PASS and `--regenerate` determinism PASS.
`scripts/collect-evidence-pr1.sh` validate 0, reproducibility 0;
kubectl 127, web/prometheus/database SKIPPED. TC-06 and TC-07
remain blocked, as above.
