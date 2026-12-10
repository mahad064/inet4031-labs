# Scrum and Team Collaboration — INET 4031 Applied Data Science

**Status: template / plan, not a record of meetings held.**
This capstone is a solo student project in this workspace. There is no
separate team to stand up with. Collaboration is therefore through
GitHub: branch, pull request, review, and issues — not invented meetings.
Do not claim a standup, sprint review, or retrospective happened unless
you record its date and notes here.

## Roles (solo)
- Product Owner / Developer: Abdulaahi Mahad (mahad064) — owns the backlog, the code, and the PR
- Scrum Master (rotating, solo): Abdulaahi Mahad — owns the sprint board and the definition of done
- Reviewer: course instructor, via PR #1 review

## Product backlog (Weeks 11–14)
| Item | Week | Status in PR #1 |
|---|---|---|
| Select Data Science track, Harborlight Logistics | 11 | Done |
| Create week11-kickoff branch, open PR #1 | 11 | Done — PR #1, open, mergeable, 7 files, 180 additions |
| Control matrix, 18 controls (C01–C18) | 11 | Done in PR, all Pending verification |
| Risk register, 8 risks, before / target after | 11 | Done in PR, targets not verified |
| Evidence collection script + validate.py | 11 | Done in PR |
| Install tools: venv, pandas, matplotlib, pip-audit | 11 | Proposed in WEEK11.md, NOT RUN on VM yet |
| Working Ubuntu/k3s environment + checkpoint | 11 | NOT RUN — must run on VM |
| Actual testing evidence (validate, reproducibility, infra) | 11 | Partial — validate PASS and reproducibility PASS in this workspace; kubectl / web / Prometheus / DB NOT RUN / SKIPPED |
| CI/CD pipeline (.github/workflows/ci.yml) | 11 | Proposed in this package, NOT yet added to PR / run on GitHub |
| Week 12 analysis: volume, category, resolution | 12 | Planned — analysis numbers in docs/week14-analysis.md are from the synthetic CSV, not a VM run |
| Week 13 staffing model: handling-time sensitivity | 13 | Planned — conditional model only, see week14-analysis.md |
| Week 14 final presentation and demonstration | 14 | In progress — slides in this package |

## Sprint 1 — Week 11 kickoff
- Goal: establish structure, controls, risks, evidence, and a PR — no staffing claim yet
- Done: track, branch, PR, 18 controls, 8 risks, scripts, WEEK11.md
- Not done: VM run, checkpoint, tool install on VM, CI run, Scrum records beyond this file

## Ceremonies (template)
- Sprint planning: at the start of each week, pick backlog items, record them here with dates
- Daily standup (solo, written): what was done, what is next, what is blocked — one line per day, in this file
- Sprint review: demo the PR / evidence folder, record reviewer feedback
- Retrospective: what to keep / change next week — one paragraph, dated

## Definition of done (Week 11)
A backlog item is done only when: it is committed on week11-kickoff,
it is in PR #1, its evidence is in an unedited evidence folder or a
CI run, and any check not run is marked NOT RUN / Pending — never PASS
without a run.

## Collaboration record
- GitHub: github.com/mahad064/inet4031-labs, branch week11-kickoff, PR #1
- PR review: requested from instructor via PR #1; no approval recorded yet
- Issues: use GitHub Issues for each open risk / pending VM check, link the issue number here when created
