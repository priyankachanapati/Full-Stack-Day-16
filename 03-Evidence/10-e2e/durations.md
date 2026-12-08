# Playwright: three consecutive runs, per test

From each run's `html-report/results.json` (retries 0, workers 1).

| Spec | Test | Run 1 | Run 2 | Run 3 |
|---|---|---|---|---|
| ai-triage.spec.ts | employee creates a ticket; the agent asks the AI, edits the suggestion and the decision is applied | passed 1.3s (attempts 1) | passed 1.1s (attempts 1) | passed 1.1s (attempts 1) |
| ai-triage.spec.ts | accepting without changes and rejecting are recorded as such | passed 0.8s (attempts 1) | passed 0.8s (attempts 1) | passed 0.7s (attempts 1) |
| ai-triage.spec.ts | when the provider is down the agent gets a clear message and manual triage still works | passed 0.8s (attempts 1) | passed 0.8s (attempts 1) | passed 0.8s (attempts 1) |
| ai-triage.spec.ts | the assistant streams its answer into the page | passed 1.7s (attempts 1) | passed 1.7s (attempts 1) | passed 1.8s (attempts 1) |
| ai-triage.spec.ts | the assistant shows a clear error when the provider is down | passed 0.4s (attempts 1) | passed 0.4s (attempts 1) | passed 0.4s (attempts 1) |
| sla.spec.ts | the due date is shown in the local time of the browser | passed 0.3s (attempts 1) | passed 0.3s (attempts 1) | passed 0.3s (attempts 1) |
| sla.spec.ts | employee: dashboard, overdue label, new ticket with due date, resolving ends overdue | passed 0.8s (attempts 1) | passed 0.9s (attempts 1) | passed 0.9s (attempts 1) |
| sla.spec.ts | agent: the dashboard matches the tickets of all users | passed 0.3s (attempts 1) | passed 0.3s (attempts 1) | passed 0.4s (attempts 1) |
| ticket-agent.spec.ts | the assistant answers from the ticket tools and shows the tool trace | passed 1.2s (attempts 1) | passed 1.2s (attempts 1) | passed 1.2s (attempts 1) |
| ticket-agent.spec.ts | a comment is written only after the person approves it; a rejected one never | passed 2.9s (attempts 1) | passed 2.9s (attempts 1) | passed 2.9s (attempts 1) |
| ticket-agent.spec.ts | another employee cannot approve or see someone else’s proposal | passed 0.6s (attempts 1) | passed 0.6s (attempts 1) | passed 0.6s (attempts 1) |
| ticket-lifecycle.spec.ts | flow 1 – create: a new ticket is saved and shown in the list and on its own page | passed 0.9s (attempts 1) | passed 0.9s (attempts 1) | passed 0.9s (attempts 1) |
| ticket-lifecycle.spec.ts | flow 2 – update: edited title and priority are saved and survive a reload | passed 0.9s (attempts 1) | passed 0.9s (attempts 1) | passed 0.9s (attempts 1) |
| ticket-lifecycle.spec.ts | flow 3 – close: the ticket goes through the workflow to closed, and stays closed after a reload | passed 1.0s (attempts 1) | passed 1.0s (attempts 1) | passed 1.0s (attempts 1) |
