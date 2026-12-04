# Defect report template (proposed by the developer – to be agreed with the QA partner)

Copy one block per defect into `defect-log.md`.

| Field | Content |
|---|---|
| Defect ID | QA-<nn> |
| Summary | One line: what is wrong, where |
| Environment | Commit SHA, browser + version, API port, seed data used |
| Preconditions | User, role, ticket state |
| Reproduction steps | Numbered, minimal |
| Expected result | From the spec or the UI text |
| Actual result | What happened (exact message) |
| Severity | S1 blocker / S2 major / S3 minor / S4 cosmetic |
| Screenshots or trace | File name or Playwright trace path |
| Reproducibility | Always / sometimes (x of y) / once |
| Reported by | QA partner name |
| Assigned owner | Developer name |
| Fix | Commit SHA and one-line explanation |
| Regression test | Test file and test name that fails before the fix and passes after |
| Status | New / Confirmed / Fixed / Verified by QA / Won't fix (reason) |

Agreement: _pending – both partners initial and date here when agreed._
