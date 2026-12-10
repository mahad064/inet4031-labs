# Challenge Documentation — Answers
**Abdulaahi Mahad — INET 4031, Applied Data Science track**
**Harborlight Logistics Support Desk — Dana Okafor / Priya Nair**
**Due: Sun Dec 13, 2026, 11:59pm — 220 points — Not submitted yet**

## What this assignment actually asks

The Canvas page has no separate written questions. The "answers" are the
repository / pull-request deliverables in its 8 steps, graded by the
220-point rubric below. This file gives the answer for each step and each
rubric criterion, with the exact evidence file in this package.

Submit through your repository and pull request, then share the link in
Canvas: https://github.com/mahad064/inet4031-labs/tree/main/capstone/data-science
— before merge, submit the PR instead: https://github.com/mahad064/inet4031-labs/pull/1

## The 8 steps — answers

1. **Select a Challenge Track — Applied Data Science.**
   Business problem: Harborlight Logistics runs a six-agent Operations
   Support Desk. Dana Okafor must decide how many agents to staff, on
   which shifts, and which incident categories drive the load, before the
   next quarterly business review. Evidence: `README.md`,
   `capstone/data-science/report.md`, track repo
   https://github.com/INET4031-Labs/inet4031-track-data-science

2. **Create your kickoff branch — `week11-kickoff`.**
   Existing PR #1 is `week11-kickoff` -> `main` in
   mahad064/inet4031-labs. Update that PR — do not open a second one.

3. **Open a Pull Request — PR #1, already open.**
   Title to use: "Challenge Demo — Applied Data Science
   (Harborlight Logistics) — Abdulaahi Mahad".
   Full body: `PR_DESCRIPTION.md` in this package.

4. **Run and Checkpoint Your Environment — honestly NOT RUN here.**
   Procedure is in `capstone/data-science/docs/environment-checkpoint.md`.
   In this workspace kubectl / k3s / psql are not installed, so the
   checkpoint could not be run here. It must be run on your Ubuntu/k3s VM
   before you present it as passed. Do not claim it passed.

5. **Install Track Tools — Python 3, pandas, matplotlib, scipy.**
   Versions actually used: `capstone/data-science/TOOL-VERSIONS.txt`
   and `requirements.txt` (pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4).
   Create the venv with `python3 -m venv ~/data-science-venv` and install
   inside it — never system pip. Evidence: `docs/tools.md`.

6. **Expand the Control Matrix — 18 controls, at least 15 required.**
   `capstone/data-science/docs/control-matrix.md` and `.csv`:
   C01–C18, all marked **Pending verification** — honestly, not verified.
   They cover synthetic-data-only handling, no credentials in code,
   access control, reproducible pipeline, data-quality checks, and
   rebuild from the repo alone.

7. **Create a Risk Register — 8 risks, before and after.**
   `capstone/data-science/docs/risk-register.md` and `.csv`: R01–R08,
   with impact, likelihood, mitigation, baseline score and target
   residual score. Highest baseline is 20 (R08), highest target is 10
   (R08). These are targets, not verified results.

8. **Build an Evidence Collection Script — repeatable, tested here.**
   `capstone/data-science/scripts/collect-evidence.sh` — verify-only
   PASS, `--regenerate` determinism PASS (run 1 vs run 2 byte-for-byte
   identical). `scripts/validate.py` — 6/6 PASS.
   `scripts/collect-evidence-pr1.sh` — the shorter PR #1 version.
   Results are recorded in `docs/testing-evidence.md` and
   `docs/qa-report-final.md`.

## Rubric — 220 points, answer by criterion

### 1. CI/CD Pipeline Design & Implementation — /80
**Answer:** A GitHub Actions pipeline in `.github/workflows/ci.yml`:
push / pull request to `main` or `week11-kickoff` -> checkout -> Python 3.12
-> `pip install -r capstone/data-science/requirements.txt` ->
`bash run_pipeline.sh` in `capstone/data-science` -> upload
`output/` as an artifact. One command regenerates every CSV, PNG, and
statistic in ~4 seconds here.
**Honest limit:** the CI run on GitHub has NOT run yet — it is proposed,
not verified. There is no SAST, DAST, dependency scan, or SBOM in the
pipeline yet. Claiming a fully automated, security-scanned pipeline
would be false. To reach Exceeds, add those scans and run CI on the PR.

### 2. Security Integration & Compliance — /40
**Answer:** Shift-left in the code, not just in words: no credentials
anywhere in code or Compose files, no real customer data — all data is
synthetic, seed 4031, no real names, emails, or customer details.
Categories and resolution times are derived in the generator and
documented in `DATA.md`. Controls C01–C18 and the 8-risk register are
the policy-as-code / compliance evidence, with test cases in
`docs/qa-report-final.md`.
**Honest limit:** controls are Pending verification, and there is no
SBOM or security-test output yet.

### 3. Scrum Process & Team Collaboration — /50
**Answer:** Solo Local VM project — Abdulaahi Mahad is Scrum Master,
developer, and QA. Sprint Weeks 11–14 are in
`docs/final-sprint-retrospective.md` (with Individual Reflection) and
`docs/scrum.md`. QA test cases were written in
`docs/qa-report-final.md` before the matching work was considered done.
**Honest limit:** this is not a team — there were no team standups or
shared project board. Do not invent meetings or teammates. The
retrospective says so plainly.

### 4. Product Functionality & Quality — /30
**Answer:** The product works, end to end, from one command:
10,000 synthetic tickets, 119 days, 8,774 closed / 503 open / 723 in
progress. Three analysis CSVs (`weekly_volume.csv`,
`resolution_by_category.csv`, `category_ranking.csv`), three labeled
PNG charts (`volume_trend.png`, `resolution_distribution.png`,
`busiest_categories.png`), `data_quality.csv`, and `stats.txt`.
**Recommendation: 7–9 agents on weekdays, up from 6, extra cover
10:00–15:00, for Network and Dispatch.** Full report:
`capstone/data-science/report.md` (576 words).

### 5. Documentation & Reporting — /20
**Answer:** Complete in this package: top-level `README.md`, `RUNBOOK.md`,
`ARCHITECTURE.md`, `DATA.md`, `REBUILD-GAPS.md`, `TOOL-VERSIONS.txt`,
`requirements.txt`, `report.md`, `docs/qa-report-final.md`,
`docs/final-sprint-retrospective.md`, and this answers file.
The report maps tools, challenges, and limits honestly — including
what was planted in the generator and what has not run yet.

## Discussion questions — answers (from the track README)

These are the five questions the track asks to be added to the Google Doc.

**1. How were categories and resolution times obtained, and how would a
different choice change Dana's decision?**
Categories were assigned in the generator (`generate_tickets.py`,
seed 4031) from the ticket title, with five categories: Scanners and
handhelds, Dispatch application, Printers and labels, Logins and access,
Network. Resolution time is a lognormal draw per category, recorded as
`resolved_at` for closed tickets only. A different choice — for example,
deriving category from keywords in the description, or using a single
resolution distribution for all categories — would change the category
ranking and the Network-vs-Logins gap, and could change which categories
get extra cover. The choice is documented in `DATA.md`.

**2. Median or 90th percentile — which is more useful for staffing, and why?**
Both, for different jobs. The median (overall 3.07h) describes the
typical ticket. The 90th percentile (overall 11.52h) describes the
long tail that actually breaks a shift — Network p90 is far above its
median. For staffing, use the median for the typical load and the p90
to plan cover for slow categories, because resolution times are skewed
and the mean would be pulled by a few very long tickets.

**3. What must be checked before trusting the same analysis on real
Harborlight data?**
Check that categories are real and consistently coded, that resolution
time is measured the same way, that handling time is measured
separately (it is not in this data), that the date range covers a
representative period with no missing weeks, that there are no
duplicates or test tickets, and that no real personal data is in the
set. Re-run the pipeline on the real data and compare the numbers —
do not assume the synthetic findings transfer.

**4. Does Prometheus request data tell anything about incident volume
that the table does not?**
In principle, yes — request counts show system load, which may move
with incident volume or may not. In this project, no: the Local VM app
has no `/metrics` endpoint and Prometheus history does not exist on a
fresh cluster, so Approach C could not be reproduced with the same
numbers. That is stated in `REBUILD-GAPS.md`. Adding a `/metrics`
endpoint is a good MAKE-IT-YOURS change.

**5. Is the recommendation still sound if volume grows 20%? Show the arithmetic.**
Tickets per weekday 102.9, one shift gives 5.625 hours on tickets
(7.5h × 0.75). At 20 minutes handling: 34.3 agent-hours ÷ 5.625 =
6.1 agents today. At +20% volume: 123.5 tickets/day, 41.1 agent-hours
÷ 5.625 = **7.3 agents**. At 30 minutes handling: 51.4 ÷ 5.625 =
9.1 agents today, and at +20%: **11.0 agents**. So yes, the 7–9 range
holds at 20-minute handling, but plan for the higher end — 9 to 11 —
if volume keeps growing and handling is near 30 minutes.

## Lines not to say

- Do not claim synthetic data proves Harborlight needs more staff.
  The recommendation is a conditional range (7–9), not a proven headcount.
- Do not equate resolution time with handling time.
- Do not report the Mann-Whitney p-value as 0. Report p < 0.001.
- Do not present the growth trend or category resolution scales as
  discoveries about real operations. Both were planted in the generator.
- Do not claim the VM checkpoint, Week 13 rebuild, or CI run passed.
  They have not run yet.
