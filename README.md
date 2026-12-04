# Full-Stack-Day-16 – FS08 Automated Testing & AI-Assisted Refactoring

Test pyramid, deterministic LLM mocking, three stable Playwright flows and an AI-assisted refactor of the AI triage
module, on the ticket application from Full-Stack-Day-15 (commit `2b281b5`, copied unchanged; manifest
`02-Documentation/reused-code-day15-2b281b5.sha256`). All Day 15 features and tests are kept.

| Part | Where |
|---|---|
| In-memory DB fixtures, network guard | `01-Code/backend/tests/conftest.py` |
| CRUD and 401/403 integration tests (Activity 1) | `01-Code/backend/tests/test_crud_integration.py` |
| LLM mocking (triage route over the real Groq provider, scripted HTTP) | `01-Code/backend/tests/test_llm_mocking.py` |
| Golden characterization of the triage module | `01-Code/backend/tests/test_triage_characterization.py`, `tests/data/triage_golden.json` |
| Refactored module | `01-Code/backend/src/ticket_api/ai/triage.py` |
| Executor failure paths | `01-Code/backend/tests/test_agent_executor.py` |
| Playwright flows: create, update, close | `01-Code/frontend/e2e/ticket-lifecycle.spec.ts`, `e2e-stability.sh` |
| Edit ticket form (needed for the update flow) | `01-Code/frontend/src/components/EditTicketForm.tsx` |
| Testing strategy, fixtures, mocking, refactor measurements | `01-Code/docs/testing-strategy.md` |
| QA pairing artifact (pending partner) | `02-Documentation/QA-Pairing/` |
| Evidence | `03-Evidence/` (index: `evidence-index.md`) |

## Results
- Backend 453 tests (380 kept), coverage 98% lines / 97% with branches; frontend 91 (85 kept); activities 24 + 5.
- Playwright: 3 consecutive runs of the whole suite, 14/14 each, no retries.
- No automated test can reach a model provider (no key, network blocked; proven by a test).
- Refactor (OpenCode proposals, accepted by me): `TriageService.suggest` complexity 14 → 2, 67 → 14 lines; 20 golden scenarios unchanged.
- Scans: bandit, semgrep, pip-audit, npm audit: 0 findings.

## Run

    01-Code/run-tests.sh                                   # backend, activities, frontend (offline)
    cd 01-Code/backend && uv run pytest --cov=ticket_api --cov-branch --cov-report=html
    cd 01-Code/frontend && npm run e2e                     # Playwright, HTML report in playwright-report/
    cd 01-Code/frontend && ./e2e-stability.sh <out-dir> 3  # three consecutive runs

Document (private Google Doc): https://docs.google.com/document/d/1eN9h0H8rAAZP1q-Dl1Md-ZF1G0R5hRkX0zXBsLaS7g8/edit – its file links point to branch `001-automated-testing-refactoring`.
