# Challenge Documentation — Project Status
Abdulaahi Mahad | INET 4031 | Applied Data Science

| Requirement | Status |
|---|---|
| Track | Harborlight Logistics |
| Branch | week11-kickoff |
| Pull requests | PR #1 merged; PR #2 contains follow-up improvements |
| Environment | Ubuntu analysis and basic k3s verified; checkpoint created and booted |
| Tools | Core analysis dependencies installed |
| Controls | 18 documented; partial verification |
| Risks | 8 documented with baseline and residual estimates |
| Evidence | Core script checks passed; skipped checks recorded |

On December 11, 2026, the original Ubuntu environment produced 10,000 synthetic tickets and passed six validation checks. The saved UTM checkpoint later booted and ran the analysis pipeline successfully twice. Post-boot validation, Kubernetes checks and full service recovery remain unverified.

GitHub Actions passed on the original PR and the initial follow-up implementation. Security evidence includes dependency auditing, Bandit scanning and SBOM generation.

Remaining work: full Kubernetes application recovery, Prometheus, DAST, policy enforcement and a clean-VM rebuild. See [test evidence](capstone/data-science/docs/testing-evidence.md) and [checkpoint record](capstone/data-science/docs/checkpoint-restore-test.md).

[PR #1](https://github.com/mahad064/inet4031-labs/pull/1) | [PR #2](https://github.com/mahad064/inet4031-labs/pull/2)
