# Control matrix — Week 11
Updated December 11, 2026. Scope: fictional Harborlight Logistics support desk, synthetic CSV analysis on Ubuntu and supporting course infrastructure. Status reflects recorded evidence, not a certification of compliance.

| ID | Control | Verification / evidence | Status |
|---|---|---|---|
| C01 | Synthetic data only | [DATA.md](../DATA.md); pipeline generated synthetic tickets; no independent provenance audit | Implemented; review pending |
| C02 | Unique ticket IDs | [Validation](ubuntu-evidence/validation.txt): unique IDs PASS | Verified |
| C03 | Required fields | Validation: required fields PASS | Verified |
| C04 | Allowed categories and statuses | Validation: allowed values PASS | Verified |
| C05 | Resolution consistency | Validation: resolution consistency PASS | Verified |
| C06 | Minimum dataset coverage | Validation: minimum row count and date coverage PASS | Verified |
| C07 | Data integrity | [Script results](ubuntu-evidence/script-results.tsv): both hash commands succeeded; independent integrity baseline not reviewed | Partial |
| C08 | Reproducible generation | Script results: reproducibility exit 0 after two runs | Verified for generator run |
| C09 | Dependency isolation | Python virtual environment used; [dependency inventory](ubuntu-evidence/dependencies.txt) | Verified |
| C10 | Dependency vulnerabilities | [Manual audit](ubuntu-evidence/security-audit.txt): no known vulnerabilities found at test time; [SBOM](../sbom.json) | Verified for scanned Python environment |
| C11 | Least privilege | RBAC query succeeded; local kubeconfig grants administrative access, least privilege not established | Partial |
| C12 | Secret protection | Selected evidence committed rather than raw kubeconfig or .env; comprehensive secret scan not demonstrated | Partial |
| C13 | Workload resource limits | Inspect course workload requests and limits after restoring deployment | Not verified |
| C14 | Service availability | [Nodes](ubuntu-evidence/nodes.txt), [pods](ubuntu-evidence/pods.txt), [web](ubuntu-evidence/web-health.txt), [database](ubuntu-evidence/database.txt); web/database tested in Docker, not k3s | Partial |
| C15 | Monitoring | Prometheus query skipped; restore and verify targets | Not verified |
| C16 | Recovery | [Checkpoint](environment-checkpoint.md): UTM clone created, booted and pipeline ran twice; full recovery unverified | Partial |
| C17 | Change control | [PR #1](https://github.com/mahad064/inet4031-labs/pull/1), branch and commit history; independent review not established | Partial |
| C18 | Staffing analysis validity | [Report](../report.md) distinguishes elapsed resolution from assumed handling time; real-world model validation outstanding | Implemented; external validation pending |

The evidence script skipped dependency, audit, web, database and Prometheus checks in the recorded run. Separate manual tests support C09, C10 and parts of C14; they do not turn those script entries into passes. See [testing summary](testing-evidence.md). All 18 controls remain in scope; no untested controls are marked verified.
