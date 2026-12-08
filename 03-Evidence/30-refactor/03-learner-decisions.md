# Refactor proposals – learner decisions (2026-12-04)

Source: OpenCode 2.3.2, model opencode/big-pickle, read-only review (`02-opencode-review.txt`).
Decisions given by the learner in the Claude Code session (multiple choice), recorded verbatim:

| Proposal (OpenCode) | Decision |
|---|---|
| 1 Extract result construction into `_initial_result` | accepted |
| 2 Replace `repaired` with the `invalid_outputs` counter, extract `_repair_messages` | accepted |
| 3 Extract the stop-or-wait decision into `_retry_delay` | accepted |
| 4 Move the retry loop into `_run_attempts` (combined end state) | accepted |

Tool decision for A148: the learner chose to record the OpenCode review (the lab A150 names Cursor/OpenCode);
GitHub Copilot was not used (Copilot CLI not installed, would need a sign-in).

Applied by Claude Code from OpenCode's diffs, one proposal per commit, tests run after each step.
Observation: with bash denied, OpenCode still used its `execute` tool (JavaScript) to read the golden file and
simulate control flow; the clone stayed unchanged (`git status` clean), but `bash: deny` alone does not stop code execution.
