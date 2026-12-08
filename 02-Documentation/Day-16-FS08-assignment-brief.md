# Day 16 – FS08 Automated Testing & AI-Assisted Refactoring – Assignment Brief

Source: `References/curriculum-fullstack-days-09-20.md` rows A145–A151 (official text wins) and the learner's Day 16 request (2026-12-04).
Status: Completed – Pending Review, except A149 (QA pairing: pending a real QA-track partner). Nothing is submitted.

## Learning objectives (A145)
- Write unit and integration tests with fixtures and mocks.
- Write Playwright E2E tests.
- Refactor safely with AI under test protection.
- Day pass: lab rubric average >= 3.5 with no criterion below 3; quiz >= 80%.

## Activities
| Row | Activity | Check (official) |
|---|---|---|
| A146 | pytest for /tasks: in-memory SQLite fixture, CRUD with TestClient, 401/403 test, mocked LLM in /summarize, coverage | fixtures, parametrize and a mocked LLM call; tests deterministic (no real API calls) |
| A147 | Playwright test for the login or main flow, headless | E2E for create -> update -> close ticket; stable across 3 consecutive runs |
| A148 | Ask Copilot to review one module; accept 2 refactors; tests still pass | refactor one module with AI; tests unchanged and green; complexity reduced |
| A149 | Pair with a QA-track learner: 5 charters, 3 Playwright tests, fix their defects, agree a defect format | both partners contribute visibly; 5-line note with one handoff improvement |
| A150 | **Lab: test pyramid and safe refactor** | >= 80% backend coverage; 3 E2E flows; mocked LLM; triage module refactored with AI, public behaviour identical. Rubric: coverage & asserts, E2E stability, mocking, refactor safety, PR description. Pass >= 3.5 |
| A151 | Knowledge check, 4 questions | >= 80% (learner, LMS) |
Required tools (A150): pytest, pytest-cov, Playwright, Cursor/OpenCode.

## Adaptations
- `/tasks` and `/summarize` do not exist in this ticket application. The tests use the real ticket routes, and the LLM
  mock targets the existing AI triage endpoint (`POST /tickets/{id}/triage`), the closest real LLM integration point.
  No endpoints were added just to match the example.
- The UI had no way to edit a ticket (only status, comments and agent triage). For "update" I added an Edit ticket form
  over the existing `PATCH /tickets/{id}`.
- AI tool: OpenCode 2.3.2 (opencode/big-pickle) for the review, as named by A150; Copilot (A148) was not available
  and the learner chose to record the OpenCode review instead.

## Code base
Full-Stack-Day-15 commit `2b281b5` (head of the merged PR #1), copied unchanged with a SHA-256 manifest. Day 15 not modified.

## Learner-only items
Videos (A146–A148), QA partner session (A149), knowledge check (A151), reading and accepting the document, PR review
and merge decision, reviewer scoring and LMS submission.
