# Week 11 Checklist — copy, run on VM, push, open PR

Use this on your Ubuntu/k3s VM. This package was built in Muse, not on that VM, so the branch, run, and PR still need to happen there.

## 1. Get these files onto your VM

Download the files from this package, or copy the whole `inet4031-week11/` folder to the VM.

Target locations in the repo (`mahad064/inet4031-labs`):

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

- If the script says PASS, fill in `docs/environment-checkpoint.md` from that evidence folder.
- If it says FAIL, fix the cause, re-run, and file the new folder — do not edit the old one.
- Update `docs/qa-report-final.md` only from the run: change a NOT RUN to PASS only after that check actually ran.

## 4. Review before commit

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

Replace each PASS / NOT RUN with the actual result from your VM run.

## 7. Submit the assignment

Submit the PR link through Start Assignment / Submissions by the deadline shown in the assignment.

## What I could not do from here

- I could not create the branch, push, or open the PR — no GitHub push access and no kubectl/k3s on this workspace.
- I could not run the real generator or the infrastructure checks — those must run on your Ubuntu/k3s VM.
- The evidence script itself was syntax-checked (`bash -n`) and tested in both modes on dummy data that met the same quality rules, with PASS in both verify-only and `--regenerate` modes. That test does not replace a run on your VM with the real generator.
