# Week 11 Checklist — copy, run on VM, push, open PR





```
capstone/data-science/docs/control-matrix.md
capstone/data-science/docs/control-matrix.csv
capstone/data-science/docs/risk-register.md
capstone/data-science/docs/risk-register.csv
capstone/data-science/docs/environment-checkpoint.md
capstone/data-science/docs/tools.md
capstone/data-science/scripts/collect-evidence.sh
capstone/data-science/README-week11-kickoff.md
  — or merge its §1–§7 into the existing capstone/data-science/README.md
```

Do not overwrite `DATA.md`, `generate_tickets.py`, or the existing outputs.

## 2. Create the branch

```bash
cd ~/inet4031-labs   # or wherever your clone lives
git status
git checkout main
git pull
git checkout -b week11-kickoff
```

## 3. Run and checkpoint the environment

```bash
cd capstone/data-science
python3 generate_tickets.py
bash scripts/collect-evidence.sh
bash scripts/collect-evidence.sh --regenerate
ls evidence/
cat evidence/<latest-timestamp>/summary.md
```


```bash
git status
git diff --stat
git diff
```

Check: no secrets, no real PII, no passwords / tokens / connection strings in the diff. The generator and outputs are synthetic — confirm that in the diff.

## 5. Commit and push

```bash
git add capstone/data-science/docs/control-matrix.md capstone/data-science/docs/control-matrix.csv capstone/data-science/docs/risk-register.md capstone/data-science/docs/risk-register.csv capstone/data-science/docs/environment-checkpoint.md capstone/data-science/docs/tools.md capstone/data-science/scripts/collect-evidence.sh capstone/data-science/README-week11-kickoff.md
git commit -m "Week 11 kickoff: data-science track — control matrix, risk register, evidence script, environment checkpoint"
git push -u origin week11-kickoff
```

If you added an evidence folder, add it too — or note its timestamp in the PR and keep it local. Do not commit a folder you hand-edited.

## 6. Open the pull request

On GitHub, open a PR from `week11-kickoff` to `main` with this description:

```
Week 11 kickoff — Applied Data Science (Harborlight Logistics)

Track: capstone/data-science, synthetic tickets only, seed 4031, 10,000 rows, 119-day span.

Includes:
- Control matrix: 18 controls (docs/control-matrix.md/.csv)
- Risk register: 8 risks (PR #1), before/after scores (docs/risk-register.md/.csv)
- Evidence script: scripts/collect-evidence.sh
- Environment checkpoint: docs/environment-checkpoint.md

Evidence run: evidence/<timestamp>/
Data quality: PASS / FAIL (from that run)
Determinism (--regenerate): PASS / FAIL / NOT RUN
PostgreSQL: PASS / NOT RUN
Kubernetes: PASS / NOT RUN
Prometheus up: PASS / NOT RUN
Restart persistence: PASS / NOT RUN
```



