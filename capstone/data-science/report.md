# Harborlight Logistics — Support Desk Staffing Report

**For:** Dana Okafor, Director of Operations, and Priya Nair, Head of Support Desk
**From:** Abdulaahi Mahad — Data Science track, INET 4031 capstone
**Repo:** https://github.com/mahad064/inet4031-labs — `capstone/data-science/`
**Data:** 10,000 synthetic incidents, 2026-07-01 to 2026-10-28 (119 days), seed 4031
**Recommendation first:** **7–9 agents on weekdays, up from 6 today, with extra cover 10:00–15:00 and for Network and Dispatch incidents.** Measure real handling time first — the exact number depends on it (see §3).

## 1. The question

Does the six-agent Support Desk need more people before the next quarterly
business review? Priya says agents are drowning. This report answers with
numbers, not gut feeling.

## 2. What we found

**Volume is growing, and it is concentrated.** 10,000 incidents in 120 days,
83 per day overall, 103 per weekday. Weekly volume rose by 15.5 incidents
per week (slope 15.5, p = 0.002, 18 weeks). 88.5% of incidents arrive on
weekdays, and half arrive at 10:00 or 13:00 (25–26 per weekday at each hour).
First and last weeks in the data are partial weeks.

**Scanners and Dispatch keep the desk busiest.** Scanners and handhelds
2,692 (26.9%), Dispatch application 2,364 (23.6%), Printers and labels
1,884 (18.8%), Logins and access 1,865 (18.6%), Network 1,195 (12.0%).

**Resolution is slowest for Network.** Median resolution (closed tickets):
Network 7.14 hours, Dispatch 5.63, Scanners 2.99, Printers 2.05, Logins 1.22.
Overall median 3.07 hours, 90th percentile 11.52 hours. Network vs Logins
is statistically significant (Mann-Whitney U, p < 0.001) — Network really
does take longer in this data.

Charts: `output/volume_trend.png`, `output/resolution_distribution.png`,
`output/busiest_categories.png`. Tables: `output/weekly_volume.csv`,
`output/resolution_by_category.csv`, `output/category_ranking.csv`.

## 3. How we got the number

Resolution time is **not** handling time — it is how long an incident stays
open. Staffing needs a handling-time assumption, so we show the arithmetic
and test it.

Model: agents needed = (tickets per weekday × handling time per ticket)
÷ (7.5 hours per shift × 0.75 of the shift spent on tickets).

Tickets per weekday = 102.9. One shift gives 5.625 hours on tickets.

- 15 min handling: 25.7 agent-hours ÷ 5.625 = **4.6 agents**
- 20 min handling: 34.3 ÷ 5.625 = **6.1 agents**
- 30 min handling: 51.4 ÷ 5.625 = **9.1 agents**

Six agents are enough only if real handling averages about 20 minutes or
less. At 30 minutes they are short by about three agents on a weekday.
That is why the recommendation is a range, not a single proven headcount.

**If volume grows 20%:** at 20 minutes handling, 7.3 agents are needed;
at 30 minutes, 11.0 agents. Plan for the higher end if growth continues.

## 4. Assumptions and limits

- **All data is synthetic.** Weekday/hour peaks, growth, and category
  resolution scales were planted in the generator (see `DATA.md`). They
  are not discoveries about real Harborlight operations.
- Handling time is **assumed**, not measured — no handling time is in the
  data. Measure it from real agent logs before hiring to a single number.
- Resolution times are skewed; medians and 90th percentiles are used,
  not means. 12.3% of tickets were still unresolved at the end of the
  window, mostly recent ones, by design.

## 5. Recommendation

**Hire to 7–9 agents for weekday cover, from 6 today, with the extra
cover focused 10:00–15:00 and on Network and Dispatch incidents.**
Start at 7 if measured handling is near 20 minutes; go to 9 if it is
near 30 minutes. Re-run this pipeline on real handling-time data before
the quarterly review — one command, `bash run_pipeline.sh`, regenerates
every CSV, chart, and statistic in this report.
