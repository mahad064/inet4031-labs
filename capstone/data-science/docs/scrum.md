# Scrum and project collaboration — INET 4031 Applied Data Science

Updated December 11, 2026. This is an individual project activity record and proposed backlog, not evidence of team ceremonies. No meetings, attendance, reviewer approval or active external Scrum board are asserted without records.

## Roles
Abdulaahi Mahad: individual developer and backlog owner; self-management of sprint tasks. Course instructor: intended reviewer through PR #1. Formal team roles and participation are not documented here.

## Backlog / status board

| Item | Status | Evidence |
|---|---|---|
| Select Harborlight Logistics Applied Data Science track | Done | [PR #1](https://github.com/mahad064/inet4031-labs/pull/1) |
| Kickoff branch and PR | Done | week11-kickoff; open PR |
| 18 controls and eight risks | Documented; partial verification | [Controls](control-matrix.md), [risks](risk-register.md) |
| Install Ubuntu track tools | Done | [Tools](tools.md) |
| Run synthetic analysis and validate | Done | [Testing](testing-evidence.md), [report](../report.md) |
| Repeatable evidence collection | Done for core checks | [Script results](ubuntu-evidence/script-results.tsv) |
| Dependency audit and SBOM | Done for local Python environment | [Audit](ubuntu-evidence/security-audit.txt), [SBOM](../sbom.json) |
| Basic k3s and Docker service checks | Done; course k3s workloads pending | [Testing](testing-evidence.md) |
| Save VM checkpoint | Created; recovery untested | [Checkpoint](environment-checkpoint.md) |
| CI pipeline | Implemented; prior successful run, latest status not asserted | [Workflow](../../../.github/workflows/ci.yml), [prior run](https://github.com/mahad064/inet4031-labs/actions/runs/48462535076) |
| Restore course k3s application and Prometheus | Pending | Remaining infrastructure gap |
| Additional security tests, independent review | Pending | SAST, DAST, policy enforcement and secrets review not established |
| Final demo and submission | Pending | Student to record and submit |

## Dated activity record (reconstructed from actual project evidence)
- December 9–10: kickoff PR and local-workspace pipeline/validation work; earlier CI run #4 succeeded on commit 6a2eeb3. See [testing evidence](testing-evidence.md).
- December 11 morning: corrected Ubuntu clock after TLS certificate validation failed; installed k3s; cloned kickoff branch; installed Python dependencies in a virtual environment; ran synthetic pipeline and six validation checks.
- December 11 morning: resolved Kubernetes configuration access for evidence queries; ran evidence script and manual Python dependency audit; generated SBOM; verified existing Docker web and PostgreSQL health.
- December 11 morning: Git HTTPS authentication initially failed; GitHub CLI browser authentication enabled successful push of commit 9c5ba43 (12 evidence/chart/SBOM files). Shut down original VM, created and renamed UTM clone Week11-Kickoff-Checkpoint.
- December 11: documentation updated to reflect verified tests and outstanding gaps.

## Sprint review and retrospective preparation
Review material: pipeline outputs, validation, security evidence and checkpoint documentation. Suggested retrospective points for student confirmation: keep repeatable scripts and selective evidence commits; improve early clock checks, environment recovery procedures and authentication setup; verify remaining infrastructure before claiming completion. These are observations for a future review, not a claim that a formal retrospective occurred.

## Definition of done
Code or documentation committed to kickoff branch and available through PR #1; actual test evidence linked; skipped or failed tests explicitly recorded. A checkpoint is created only when the backup exists; recovery is a separate test.

## Next actions
Student to record actual stand-up/review/retrospective notes if held, confirm role requirements with instructor, use an actual project board if required, and attach reviewer feedback if received. Do not invent earlier ceremonies or team participation.
