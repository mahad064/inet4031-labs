# Checkpoint recovery test

## Recorded results — December 11, 2026
The UTM checkpoint `Week11-Kickoff-Checkpoint` was created from the original Linux 2 VM. Student screenshots at approximately 12:38–12:39 CST show the checkpoint running Ubuntu and completing the analysis pipeline twice.

| Check | Result |
|---|---|
| Checkpoint boot | Successful |
| Python environment activation | Successful |
| Pipeline execution | Completed twice |
| Dataset | 10,000 synthetic tickets; 8,774 closed; 119-day span |
| Outputs | Three analysis CSVs, three PNG charts and statistics |
| Separate post-boot validation | Not verified |
| Post-boot Kubernetes readiness and evidence script | Not verified |
| Full application and Prometheus recovery | Not verified |
| Clean-VM rebuild | Not performed |

Source: student-provided UTM terminal screenshots, December 11. The screenshots show completion messages; a separate exit-code capture was not recorded.

## Recovery procedure
The checkpoint is booted independently of the original VM. Local configuration and credentials remain outside version control.

```bash
source ~/data-science-venv/bin/activate
cd ~/inet4031-labs/capstone/data-science
bash run_pipeline.sh
python3 scripts/validate.py
kubectl get nodes
kubectl get pods -A
bash scripts/collect-evidence.sh
```

Expected results are 10,000 tickets, six validation passes, a Ready node and documented results for each evidence check. The application and monitoring recovery are separate verification tasks.
