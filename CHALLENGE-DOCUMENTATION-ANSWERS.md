# Challenge Documentation — Applied Data Science
Abdulaahi Mahad | INET 4031 | Harborlight Logistics

## Kickoff requirements
1. Applied Data Science track: incident volume, resolution duration and staffing for a fictional six-agent support desk.
2. Development branch: `week11-kickoff`.
3. Pull requests: [original implementation](https://github.com/mahad064/inet4031-labs/pull/1) and [additional improvements](https://github.com/mahad064/inet4031-labs/pull/2).
4. Ubuntu/k3s environment tested; UTM checkpoint created and subsequently booted successfully. The analysis pipeline ran twice in the checkpoint on December 11. Full infrastructure recovery remains unverified.
5. Core analysis tools installed in a Python virtual environment; actual versions are documented in [tools](capstone/data-science/docs/tools.md).
6. [Control matrix](capstone/data-science/docs/control-matrix.md): 18 controls with individual verification statuses.
7. [Risk register](capstone/data-science/docs/risk-register.md): eight risks, baseline scores, provisional residual estimates and target scores.
8. [Evidence collection](capstone/data-science/scripts/collect-evidence.sh): repeatable generation, validation, reproducibility and infrastructure checks; [test results](capstone/data-science/docs/testing-evidence.md) distinguish completed and skipped checks.

## Rubric alignment
- CI/CD: GitHub Actions automates analysis, validation, dependency auditing, Bandit SAST, SBOM generation and artifact upload. PR #1 and the initial PR #2 implementation passed CI. Full deployment and DAST remain outstanding.
- Security: synthetic data, dependency auditing, SBOM and control-specific evidence. Policy enforcement and comprehensive secrets verification remain incomplete.
- Scrum: individual backlog, dated activity records, review material and retrospective observations. Formal team ceremonies and an external project board are not documented.
- Product: one command generates 10,000 synthetic tickets, three analysis CSVs, three charts and statistics. Six validation checks passed in the original Ubuntu environment.
- Documentation: README, runbook, architecture, QA, risk register, controls, test evidence and staffing report.

## Discussion
1. Categories and resolution durations are generated using fixed seed 4031 and category-specific distributions. Different assumptions can change category rankings and staffing priorities.
2. The median describes typical elapsed resolution duration (3.07 hours); the 90th percentile (11.52 hours) describes the long tail. Neither measures actual agent handling time.
3. Real data requires consistent categories, representative date coverage, duplicate and missing-value checks, measured handling time and privacy safeguards.
4. Prometheus can provide independent system-load measurements, but this analysis does not use live metrics. Prometheus recovery remains outstanding.
5. At 102.9 tickets per weekday and 5.625 productive hours per agent, 20-minute handling requires about 6.1 agents; 20% growth increases this to 7.3. At 30 minutes the corresponding estimates are 9.1 and 11.0. The conditional recommendation is 7–9 weekday agents, with extra coverage 10:00–15:00 and attention to Network and Dispatch.

## Limitations
The dataset is synthetic. Checkpoint boot and analysis execution were verified by student screenshots, but complete infrastructure recovery and fresh-VM rebuild have not been verified. The recommendation depends on actual handling time.

AI-assisted drafting and editing were used for project documentation; execution evidence reflects the recorded tests.
