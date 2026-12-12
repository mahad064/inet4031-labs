# Environment checkpoint

## Current Ubuntu VM checkpoint — December 11, 2026

| Field | Actual value |
|---|---|
| Original VM | Linux 2, UTM, ARM64, Ubuntu 26.04.1 LTS, 4 GB configured RAM |
| Checkpoint | Week11-Kickoff-Checkpoint, powered-off UTM clone, 19.78 GB shown in UTM |
| Created | December 11, 2026, approximately 10:57–10:58 CST |
| Repository | week11-kickoff, PR #1; evidence committed as 9c5ba43 |
| Pipeline | 10,000 synthetic tickets, 8,774 closed, 119-day span; three analysis CSVs and three PNG charts generated |
| Validation | Six of six checks passed |
| Kubernetes | k3s v1.37.3+k3s1; node Ready; system pods Running or Completed |
| Web and database | Existing Week 2 Docker Compose services: HTTP health returned status ok; PostgreSQL SELECT 1 returned 1 |
| Security | pip check found no broken requirements; pip-audit reported no known vulnerabilities; Python SBOM generated |
| Evidence | [Ubuntu evidence](ubuntu-evidence/), [SBOM](../sbom.json) |
| Restore test | Checkpoint boot and analysis pipeline completed twice at approximately 12:38–12:39 CST; full recovery unverified |
 
The original VM was shut down using systemctl poweroff -i after a desktop-session inhibitor prevented ordinary shutdown. The separate clone was created and renamed in UTM; both VMs were shown stopped. The checkpoint is stored locally outside Git because it contains configuration and credentials. The recovery record documents the subsequent successful boot and analysis runs.

## Remaining gaps

The original OpenTofu-managed course application and database have not been restored inside k3s, and Prometheus is not deployed or verified. The working Docker services are separate from the new Kubernetes system services. The synthetic CSV analysis runs on the Ubuntu host; it does not use live database or Prometheus data. Post-boot Kubernetes, validation and full service recovery remain unverified.

Earlier local-workspace tests on December 9–10 used Python 3.12.3 and are historical, not proof of VM execution. See testing-evidence.md. Credential files and unreviewed logs are excluded from published evidence.
