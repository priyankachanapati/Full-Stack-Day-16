# Partner Playwright tests – proposed structure (the tests themselves are written by the QA partner)

Place the three tests in `01-Code/frontend/e2e/partner/` (one file per test, e.g. `qa-01-<topic>.spec.ts`).
They run against the same isolated servers as the lifecycle flows (UI http://localhost:5177, API http://127.0.0.1:8023),
each run on a fresh database.

Suggested shape (from `e2e/ticket-lifecycle.spec.ts`):

```ts
import { expect, test } from '@playwright/test'
const UI = 'http://localhost:5177'

test('QA-01 <what the partner checks>', async ({ page }) => {
  // arrange: sign in (labels 'Email', 'Password', button 'Sign in'); create data through the UI or the API
  // act: use roles and labels (getByRole / getByLabel), no CSS selectors, no fixed waits
  // assert: visible result AND, where possible, the stored value via the API
})
```

Conventions we agree on: accessible locators only; no `waitForTimeout`; each test creates its own data with a
unique title; no retries to hide flakiness; run 3 times in a row before calling a test stable.
