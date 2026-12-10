# Control matrix — Week 11

Scope: Harborlight Logistics fictional support desk, local synthetic CSV and existing course Kubernetes environment. All controls are proposed or awaiting independent VM verification; no infrastructure pass is asserted.

| ID | Control | Verification / evidence | Status |
|---|---|---|---|
| C01 | Synthetic data only | DATA.md; review dataset provenance | Pending verification |
| C02 | Unique ticket IDs | validate.py checks uniqueness | Pending verification |
| C03 | Required fields | validate.py checks nonempty fields | Pending verification |
| C04 | Allowed categories and statuses | validate.py checks enumerations | Pending verification |
| C05 | Resolution consistency | validate.py checks timestamps and durations | Pending verification |
| C06 | Minimum dataset coverage | validate.py checks 10,000 rows and 90 days | Pending verification |
| C07 | Data integrity | SHA-256 evidence | Pending verification |
| C08 | Reproducible generation | Compare two generator runs | Pending verification |
| C09 | Dependency isolation | Python virtual environment; pip freeze | Pending verification |
| C10 | Dependency vulnerabilities | pip-audit report | Pending verification |
| C11 | Least privilege | kubectl auth can-i checks; review RBAC | Pending verification |
| C12 | Secret protection | Never collect secret values; review tracked files | Pending verification |
| C13 | Workload resource limits | Inspect resource requests and limits in course namespace | Pending verification |
| C14 | Service availability | Node readiness, pods and service health | Pending verification |
| C15 | Monitoring | Prometheus up query | Pending verification |
| C16 | Recovery | UTM checkpoint and documented restore procedure | Pending verification |
| C17 | Change control | Git branch, commit and pull request review | Pending verification |
| C18 | Staffing analysis validity | Distinguish resolution time from handling time; document assumptions | Pending verification |
