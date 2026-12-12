# Challenge Documentation — Answers
**Abdulaahi Mahad — INET 4031, Applied Data Science track**
**Harborlight Logistics Support Desk — Dana Okafor / Priya Nair**




1. ** Select a Challenge Track — Applied Data Science.**
Business problem: Harborlight Logistics runs a six-agent Operations
Support Desk. Dana Okafor must decide how many agents to staff, on
decide how many agents to staff, on which shifts, and which incident categories drive the load, before the next quarterly business review.
next quarterly business review. Evidence: `README.md`,
`capstone/data-science/report.md`, track repo
https://github.com/INET4031-Labs/inet4031-track-data-science

2. ** Create your kickoff branch — `week11-kickoff`.**
Existing PR #1 is `week11-kickoff` -> `main` in
mahad064/inet4031-labs (update)

3. ** Open a Pull Request — PR #1, already open.**
Title to use: "Challenge Demo — Applied Data Science
(Harborlight Logistics) — Abdulaahi Mahad".
Full body: `PR_DESCRIPTION.md` in this package.

4. ** Run and Checkpoint Your Environment — honestly NOT RUN here.**
Procedure is in `capstone/data-science/docs/environment-checkpoint.md`.
Checkpoint Your Environment (NOT DONE YET)
The checkpoint was not able to be performed on the VM as the tools (kubectl, k3s, psql, etc.) have not been installed onto this VM.
Checkpoint Your Environment: As this process was not actually completed, I would follow the steps outlined in environment-checkpoint.md.

5. ** Install Track Tools — Python 3, pandas, matplotlib, scipy.**
Versions actually used: `capstone/data-science/TOOL-VERSIONS.txt`
and `requirements.txt` (pandas 2.1.4, matplotlib 3.6.3, scipy 1.11.4).
python3 -m venv ~/data-science-venv
inside it — never system pip. Evidence: `docs/tools.md`.

6. ** Expand the Control Matrix — 18 controls, at least 15 required.**
`capstone/data-science/docs/control-matrix.md` and `.csv`:
C01–C18, all marked **Pending verification** — honestly, not verified.
They cover synthetic-data-only handling, no credentials in code,
access control, reproducible pipeline, data-quality checks, and
rebuild from the repo alone.

7. ** Create a Risk Register — 8 risks, before and after.**
`capstone/data-science/docs/risk-register.md` and `.csv`: R01–R08,
with impact, likelihood, mitigation, baseline score and target
residual score. Highest baseline was 20 (R08), highest target is 10 (R08).
(R08). These are targets, not verified results.

8. ** Build an Evidence Collection Script — repeatable, tested here.**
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
`output/` as an artifact
statistic in ~4 seconds here.
**Honest limit:** the CI run on GitHub has NOT run yet — it is proposed,
not completed (no source code analyzers (SAST), vulnerability analyzers (DAST), dependency scanning, or SBOM generated)
pipeline yet. Claiming a fully automated, security-scanned pipeline
I would say that for Exceeds, incorporate SAST, DAST, dependency scanning and an SBOM and set the pipeline to trigger on PRs.

### 2. Security Integration & Compliance — /40
**Answer:** All sensitive information has been removed (for example credentials, customer names, email addresses, etc.) in favour of synthetic data generated using seed 4031. There are no customer datasets used in the project. Categories and resolution times are generated synthetically as well.
any credentials for databases or other services within the code or Compose files
synthetic data generated using a fixed seed (4031)
Categories and resolution times are derived in the generator and
Data: Control C01 – C18 and register of 8 risks as per categorised and response time outputs; data sources and generation explained in DATA.md
the policy-as-code / compliance evidence, with test cases in
`docs/qa-report-final.md`.
**Honest limit:** controls are Pending verification, and there is no
SBOM or security-test output yet.

### 3. Scrum Process & Team Collaboration — /50
**Answer:** Abdulaahi Mahad is the Scrum Master for the solo project
developer, and QA. Sprint Weeks 11–14 are in
`docs/final-sprint-retrospective.md` (with Individual Reflection) and
`docs/scrum.md`. QA test cases were written in
`docs/qa-report-final.md` before the matching work was considered done.
**Honest limit:** this is not a team — there were no team standups or
project board to add!
, project board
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
I spent time documenting everything - accurately describing data, tools, challenges and potential limitations of my approach.
what was planted in the generator and what has not run yet.

## Discussion questions — answers (from the track README)

These are the five questions for the track that need to be added to the Google Doc.

**1. How were categories and resolution times obtained, and how would a
different choice change Dana's decision?**
Categories were assigned in the generator (`generate_tickets.py`,
seed 4031) - The titles of the tickets were used to assign categories and five categories were used: Scanners and handhelds, Dispatch application, Printers and labels, Logins and access, Network
handhelds, Dispatch application, Printers and labels, Logins and access,
Network
`resolved_at` (only for closed tickets) Instead of …
deriving category from keywords in the description, or using a single
resolution distribution for all categories — would change the category
ranking and the Network-vs-Logins gap, and could change which categories
. Its important that the method for deriving categories is consistent and accurate since this affects the scores. These and other methodological decisions are captured in `DATA.md`.

**2. Median or 90th percentile — which is more useful for staffing, and why?**
Both, for different jobs. The median (overall 3.07h) describes the
typical ticket. The 90th percentile (overall 11.52h) describes the
Since the mean is affected significantly by the outlying values in the data, the 90th percentile might provide a better insight into the problem-prone areas.
median. For staffing, use the median for the typical load and the p90
Consider the skewed nature of the time-to-resolution data
because the mean would be pulled by the very long tickets in the tail, which isn’t what you’re interested in for planning staffing around slow days.

**3. What must be checked before trusting the same analysis on real
Harborlight data?**
Make sure the categories you’re interested in analysis have been consistently categorised as such - Make sure you’re looking at the correct metric(s) e.g. isn’t missing handling time
That items are categorised consistently and that each category has a decent number of data points. - That the time taken to process each item is measured consistently throughout and that this includes the time taken to actually deal with an issue (not just
Are any other SLAs (handling time, etc.) being measured?
that the time period analyzed is representative, covers a full week’s data and has no significant gaps - there are no duplicate tickets or known non-responsiveness simulator tick responses
Is there any personally identifiable information being collected?
Before trusting the analysis results, make sure to run it on the real data again and compare the numbers!
do not assume the synthetic findings transfer.

**4. Does Prometheus request data tell anything about incident volume
that the table does not?**
Does load data tell us anything about incident volume? In principal yes as a requests into your service potentially indicates system utilisation (load).
with incident volume or may not. In this project, no: the Local VM app
Cluster does not have a `/metrics` endpoint: no data is available from Prometheus History
Since Approach C required an up-to-date Prometheus history and we’re kicking off with a fresh cluster, this means Approach C won’t be reproducible on these exact data.
numbers (This is explicitly called out in REBUILD-GAPS.md). Adding a /metrics endpoint would make sense as one approach to MAKE-IT-YOURS.
endpoint is a good MAKE-IT-YOURS change.

**5. Is the recommendation still sound if volume grows 20%? Show the arithmetic.**
102.9 tickets / week ÷ 7.5 hours / week per shift × 0.75 = 5.625 agent-hours per week per shift
(7.5h × 0.75). At 20 minutes handling: 34.3 agent-hours ÷ 5.625 =
6.1 agents today. At +20% volume: 123.5 tickets/day, 41.1 agent-hours
÷ 5.625 = **7.3 agents**. At 30 minutes handling: 51.4 ÷ 5.625 =
9.1 agents today, and at +20%: 11.0 agents.
9 to 11, and that’s assuming 20% growth at 30 min.tickets. So, if the volume grows by 20%, the recommended number of agents might go from 7-9 to 9-11.
if volume keeps growing and handling is near 30 minutes.
