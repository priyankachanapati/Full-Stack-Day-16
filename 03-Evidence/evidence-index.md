# Day 16 – Evidence index

Live = produced by a real run at the time. Saved = a stored result displayed again.
Terminal pictures come from a separate Terminal window captured on its own (`screencapture -l`) with a `.txt` of the same
output. Browser pictures were taken by Playwright from the running app or from the generated HTML reports.
No test called a real model provider. The E2E password is random per run (throwaway database); Playwright HTML reports
embed it in step titles, so the report folders stay local (git-ignored) and the one step screenshot has those rows masked.

## Baseline (Day 15 code, before any change)
| File | Shows | Live / saved |
|---|---|---|
| `00-baseline/00-baseline-offline-tests.txt` | 380 backend (97%), 24 + 5 activity, 85 frontend | live |
| `00-baseline/01-baseline-backend-coverage-branch.txt` | per-module line + branch coverage (96% with branches) | live |
| `00-baseline/02-baseline-e2e.txt` | Playwright 11/11 | live |

## pytest (Activity 1, mocking)
| File | Shows | Live / saved |
|---|---|---|
| `05-pytest/01-llm-mocking-tests-live.png/.txt` | 11 LLM-mocking tests incl. the blocked real Groq call | live |
| `40-regression/02-final-offline-tests.txt` | final: all suites, lint and type checks | live |

## Coverage
| File | Shows | Live / saved |
|---|---|---|
| `20-coverage/02-backend-coverage-live.png/.txt` | per-module line + branch coverage, 453 passed, 97% | live |
| `20-coverage/03-coverage-html-summary.png` | HTML coverage summary | saved (report of the final run) |
| `20-coverage/04-coverage-html-triage.png` | HTML coverage of `ai/triage.py` after the refactor | saved |
| `20-coverage/html/`, `coverage.json`, `01-backend-coverage-terminal.txt` | full HTML report, JSON data and terminal table | live |

## Playwright (Activity 2, lab)
| File | Shows | Live / saved |
|---|---|---|
| `10-e2e/summary.txt`, `durations.md` | three consecutive runs: 14/14 each, per-test duration and attempts | live |
| `10-e2e/run-1..3/console.txt`, `html-report/results.json` | list output and JSON results of each run | live |
| `10-e2e/01..03-run-N-html-report.png` | HTML report of run 1, 2 and 3 (14 passed, 0 failed, 0 flaky) | saved (reports of the runs) |
| `10-e2e/05-run-1-report-flow2-steps.png` | steps of flow 2 in the run 1 report; password rows masked | saved |
| `10-e2e/04-lifecycle-flows-terminal-live.png/.txt` | the three flows in a terminal | live (extra run) |
| `10-e2e/50..52-e2e-flowN-*.png` | the app after flow 1 (created), flow 2 (updated), flow 3 (closed) | live (separate capture run with screenshots on) |

## Refactor (Activity 3, lab)
| File | Shows | Live / saved |
|---|---|---|
| `30-refactor/01-before-complexity.txt` | radon cc/mi/raw and function lengths before | live |
| `30-refactor/02-opencode-review.txt` | OpenCode review: problems and 4 proposals with diffs | live |
| `30-refactor/03-learner-decisions.md` | learner accepted all 4; tool decision | record |
| `30-refactor/04..08-step*-tests.txt` | 99 targeted tests before and after each step | live |
| `30-refactor/09-after-complexity.txt` | radon after | live |
| `30-refactor/10-triage-refactor.diff`, `11-triage-before.py`, `12-triage-after.py` | the actual change | saved (from git) |
| `30-refactor/13-radon-before-after-live.png/.txt` | radon on the old commit and the new file, then 99 tests | live |

## Security
| File | Shows | Live / saved |
|---|---|---|
| `60-scans/day16/*` | bandit 0, semgrep 0 (323 rules, 116 files), pip-audit 0, npm audit 0 | live |

## Pending (needs the learner or a partner)
- QA pairing (A149): partner charters, partner Playwright tests, defect reports, fixes, learning note – nothing exists yet.
- Videos, knowledge check, reviewer score, LMS.
