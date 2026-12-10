# Environment checkpoint

Status: NOT RUN. Record actual results in Ubuntu; never mark checks passed without evidence.

1. Confirm the existing course application, database, Kubernetes and monitoring configuration.
2. Run the setup and evidence script in WEEK11.md. Review node readiness, expected pod states, web HTTP response, database SELECT 1, and Prometheus target values.
3. Record Ubuntu/Python versions, Git commit, namespace, evidence folder, and any failed or skipped tests.
4. Shut down the VM cleanly. In UTM, create a supported snapshot if available; otherwise make a powered-off VM backup/clone using UTM or Finder. Keep it outside Git. Record the actual checkpoint name and date.
5. Verify recovery using a separate copy if permitted; do not overwrite the working VM. Re-run checks on the recovered copy.

| Field | Actual value |
|---|---|
| VM name | Pending |
| Date/time | Pending |
| Git commit | Pending |
| Evidence folder | Pending |
| Checkpoint name/location | Pending |
| Restore test | Not run |

Do not commit private keys, credentials, kubeconfig, database dumps, or unreviewed infrastructure logs.
