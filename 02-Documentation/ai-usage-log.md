# Day 16 – AI usage log

Tools used: **Claude Code** (Anthropic, Claude Opus 5.5) as the implementation agent; **OpenCode 2.3.2** with the free
model `opencode/big-pickle` for the AI code review of the triage module (run by Claude Code, read-only). GitHub Copilot
and Cursor were not used. No model provider was called by any automated test.

| Date (2026-12-04) | Who / tool | What happened |
|---|---|---|
| Start | Learner | Asked for Day 16 end to end from the Day 15 final code; no fabricated partner work; no merge without approval. |
| Inspection and baseline | Claude Code | Copied Day 15 `2b281b5`; baseline 380 backend (97% / 96% branch), 24 + 5 activity, 85 frontend, 11 E2E. |
| Activity 1 tests | Claude Code | In-memory SQLite fixtures, network guard, 33 CRUD/auth integration tests, 11 LLM-mocking tests; corrected two of its own wrong assumptions about the status workflow after the tests failed. |
| Characterization | Claude Code | 20 golden triage scenarios recorded from the original code before the refactor. |
| AI review | OpenCode (read-only, run by Claude Code) | Reviewed `ai/triage.py` and proposed 4 refactors with diffs. With bash denied it still used its `execute` (JavaScript) tool to read files; nothing was changed in its clone. |
| Decisions | Learner | Accepted all 4 proposals; chose OpenCode instead of setting up Copilot. |
| Refactor | Claude Code | Applied the 4 accepted diffs one per commit, tests after each; measured with radon before and after. |
| UI and E2E | Claude Code | Edit ticket form (+6 tests); 3 Playwright lifecycle flows on an isolated API/DB; 3 consecutive runs 14/14; found that a Day 14 E2E test fills fields before the next page loads (left unchanged, documented); kept the throwaway E2E password out of git (HTML reports local, one screenshot masked). |
| Coverage gap | Claude Code | 8 tests for the approved-write executor (62% -> 100%). |
| QA pairing | Claude Code (templates) | Prepared templates only; no partner contribution exists yet. |
| Not done by AI | Learner | Videos, QA pairing, knowledge check, reading/approving this work, PR merge decision, LMS. |
