# Risk register — Week 11

Impact and likelihood each use 1 (low) to 5 (high). Score = impact × likelihood; 1–5 low, 6–12 medium, 15–25 high. Baseline scores are planning estimates, not measured incidents. After scores are expected residual risks conditional on successful remediation; actual residual risks remain unverified. Owner: project team, with infrastructure changes subject to course authorization.

| ID | Risk | Before I × L | Score | Controls | Mitigation | Target after I × L | Score |
|---|---|---|---|---|---|---|---|
| R01 | Private data accidentally used | 5 × 3 | 15 | C01,C12 | Synthetic-only policy and review | 5 × 1 | 5 |
| R02 | Invalid ticket data biases analysis | 4 × 4 | 16 | C02–C06 | Validate schema and values | 4 × 1 | 4 |
| R03 | Dataset changed or lost | 4 × 3 | 12 | C07,C08,C16 | Checksums, fixed seed, checkpoint | 4 × 1 | 4 |
| R04 | Vulnerable dependencies | 4 × 3 | 12 | C09,C10 | Isolate and audit dependencies | 4 × 2 | 8 |
| R05 | Unauthorized cluster access | 5 × 3 | 15 | C11,C12 | Review least privilege and secrets handling | 5 × 1 | 5 |
| R06 | Service outage or resource exhaustion | 4 × 3 | 12 | C13–C15 | Review limits and monitor health | 4 × 2 | 8 |
| R07 | Unreviewed changes | 3 × 4 | 12 | C17 | Review pull request and preserve history | 3 × 1 | 3 |
| R08 | Misleading staffing recommendation | 5 × 4 | 20 | C18 | State assumptions and limitations | 5 × 2 | 10 |

Review actual results and revise likelihood after evidence collection in Weeks 12–14.
