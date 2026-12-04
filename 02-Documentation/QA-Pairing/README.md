# Cross-functional QA pairing (A149) – shared artifact

Status: **PENDING – no QA partner has contributed yet.** Everything in this folder was prepared by me (the developer)
as templates and starting points. Nothing here is the partner's work. The activity counts as done only when a real
QA-track learner has written their own five charters and three Playwright tests and both of us have contributed
visibly (commits or entries signed with our own names).

| File | Who fills it | Status |
|---|---|---|
| `exploratory-charters.md` | QA partner writes the 5 charters (my 5 suggested areas are only prompts) | pending |
| `defect-report-template.md` | agreed together; I proposed the first version | proposed, not yet agreed |
| `defect-log.md` | QA partner reports, I fix and add a regression test | empty |
| `partner-playwright/` | QA partner's 3 Playwright tests (structure proposed in its README) | pending |
| `collaboration-log.md` | both of us, dated entries | first entry only (mine) |
| `learning-note.md` | me: 5 lines after the session | template only |

How the partner runs the app and tests: `01-Code/README` section "Run the checks"; the partner's tests run with
`cd 01-Code/frontend && npx playwright test --workers=1 e2e/partner/` once they are copied there.
