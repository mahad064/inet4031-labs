# Risk register — Week 11
Updated December 11, 2026. Impact (I) and likelihood (L) use 1–5; score = I × L. Scores 1–5 low, 6–12 medium, 15–25 high. Before and target-after estimates from kickoff are retained. Current residual scores below are provisional planning estimates based on recorded mitigations, not measured incident probabilities or formal risk acceptance. Unverified mitigations receive no reduction where evidence is insufficient.

| ID | Risk | Before I × L (score) | Mitigation / evidence | Current estimated I × L (score) | Target after I × L (score) |
|---|---|---|---|---|---|
| R01 | Private data accidentally used | 5 × 3 (15) | C01,C12: synthetic generator used; provenance and secret review incomplete | 5 × 2 (10) | 5 × 1 (5) |
| R02 | Invalid ticket data biases analysis | 4 × 4 (16) | C02–C06: six validation checks passed | 4 × 1 (4) | 4 × 1 (4) |
| R03 | Dataset changed or lost | 4 × 3 (12) | C07,C08,C16: repeat-generation comparison passed; UTM clone saved; boot and pipeline verified; full recovery unverified | 4 × 2 (8) | 4 × 1 (4) |
| R04 | Vulnerable dependencies | 4 × 3 (12) | C09,C10: isolated environment, pip check, audit and SBOM; scan limited to Python packages and test date | 4 × 2 (8) | 4 × 2 (8) |
| R05 | Unauthorized cluster access | 5 × 3 (15) | C11,C12: RBAC query succeeded but local administrative access remains; least privilege not verified | 5 × 3 (15) | 5 × 1 (5) |
| R06 | Service outage or resource exhaustion | 4 × 3 (12) | C13–C15: basic k3s healthy; Docker web/DB checks passed; monitoring and course deployment not restored | 4 × 3 (12) | 4 × 2 (8) |
| R07 | Unreviewed changes | 3 × 4 (12) | C17: branch and open PR preserve history; independent review not established | 3 × 3 (9) | 3 × 1 (3) |
| R08 | Misleading staffing recommendation | 5 × 4 (20) | C18: synthetic design and handling-time sensitivity explicitly documented; real handling data unavailable | 5 × 3 (15) | 5 × 2 (10) |

Evidence: [control matrix](control-matrix.md), [Ubuntu tests](testing-evidence.md), [checkpoint](environment-checkpoint.md), [staffing report](../report.md). These scores are provisional planning estimates. Reassess after checkpoint recovery testing, least-privilege and secrets review, workload limits, Prometheus restoration, instructor review and real handling-time measurements. Target residual scores have not all been achieved or verified.
