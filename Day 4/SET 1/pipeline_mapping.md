# Set 1 – Definition of Done (DoD) Mapped to Build Pipeline

To make the Digital Wallet team's **Definition of Done** enforceable, objective, and automatic, each DoD criterion is embedded as a mandatory gate inside the CI/CD build pipeline (**Build -> Test -> Review -> Merge**):

| Pipeline Stage | Automated & Human Checks Executed | Definition of Done (DoD) Criteria Satisfied | Failure Behaviour |
| :--- | :--- | :--- | :--- |
| **1. Build** | Compile/package service & mobile artifacts; run dependency vulnerability scan (`pip-audit`/`npm audit`), static type checks, and linter (`ruff`/`eslint`). | Code compiles cleanly in a reproducible environment; zero critical dependency CVEs; adheres to team formatting & coding standards. | Pipeline halts immediately; developer notified on PR before reviewers spend time. |
| **2. Test** | Execute unit test suite, mocked payment-gateway contract tests, and ephemeral DB integration tests; enforce `>= 80%` code coverage threshold. | All business logic (idempotent wallet credits, atomic P2P locks, refund rules) is verified automatically with zero regressions. | Build fails red; merge button stays locked until tests and coverage pass. |
| **3. Review** | Require `>= 1` peer code review approval + QA exploratory sign-off on staging preview build against Given/When/Then Acceptance Criteria; check OpenAPI docs updated. | Code is peer-reviewed for security/maintainability; every Acceptance Criterion and edge case is verified in staging; API specs are current. | PR remains in `Changes Requested` / `In Review` until approvals and QA sign-off are recorded. |
| **4. Merge** | Squash-and-merge to `main` via protected branch rules; trigger automated tag, staging/release artifact publish, and Jira transition to `Done`. | Increment is integrated cleanly into `main`, deployment-ready, traceable to Jira ticket, and potentially shippable for Product Owner acceptance. | Direct pushes to `main` are blocked; only green, fully reviewed PRs can enter `Done`. |

**Summary:** By enforcing **Build -> Test -> Review -> Merge** gates in CI/CD, no incomplete or unverified code can enter `main`, ensuring every item marked **Done** genuinely meets the team's Definition of Done.
