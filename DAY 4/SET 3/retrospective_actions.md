# Set 3 – Sprint Retrospective (Start–Stop–Continue), SMART Actions & Automation Note

## 1. Start – Stop – Continue Retrospective

| **START** | **STOP** | **CONTINUE** |
| :--- | :--- | :--- |
| - Finalising and publishing OpenAPI/Swagger contracts **before** Sprint Planning as part of DoR.<br>- Using a formal **Scope-Swap Checklist** (equal-point trade-off) for mid-sprint PO requests.<br>- Swarming on `In Review` stories from Day 7 onward so nothing finishes at 80% on Day 10. | - Pulling UI stories into a sprint when backend API contracts are undefined.<br>- Starting lower-priority stories late while `EL-104` sits waiting in QA/Review.<br>- Accepting verbal mid-sprint scope additions without checking Sprint Goal impact. | - Holding the line on **Definition of Done** under launch pressure.<br>- Surfacing blockers transparently during Daily Stand-up.<br>- Cross-functional pairing across Frontend, Backend, and QA. |

---

## 2. Three SMART Action Items

| # | Action Item | **S**pecific | **M**easurable | **A**chievable | **R**elevant | **T**ime-bound | Owner |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | **Enforce API Contract in DoR** | Require a reviewed OpenAPI/Swagger link on every API-dependent Jira story before Sprint Planning. | **100%** of Sprint 5 API stories have contracts linked; **0** blocked days from missing contracts. | Team already uses Swagger (~30 mins in refinement). | Prevents `EL-103` missing-contract blockers. | Completed **2 days before Sprint 5 Planning**. | **Tech Lead & Backend Dev** |
| **2** | **Apply WIP Limit & Day-8 Swarming** | Set a Jira board WIP limit of **2 stories** in `In Progress`/`In Review` and swarm on unclosed items Day 8. | Reduce carryover stories from **1 (`EL-104`) to 0**; **100%** DoD on committed items. | 5-minute Jira Board config + team discipline. | Eliminates 80%-done partial work at sprint end. | Active from **Day 1 of Sprint 5**, reviewed at Sprint 5 Retro (**10 days**). | **Scrum Master & Developers** |
| **3** | **Formalise Mid-Sprint Scope-Swap Rule** | Publish a 1-page Scope-Change rule requiring equal-point removal of an unstarted story and Sprint Goal check. | **100%** of mid-sprint requests use the swap checklist without exceeding **30 SP**. | Simple documented workflow agreed by PO & team. | Protects Sprint Goal during launch crunches. | Approved **before Sprint 5 Kickoff** (within **3 working days**). | **Product Owner & Scrum Master** |

---

## 3. How Automation Supports the Definition of Done (DoD)
1. **Unit & Integration Tests:** Automatically verify core business logic (quiz scoring, completion %, certificate eligibility) on every push, catching regressions immediately and proving functional DoD criteria objectively.
2. **Linting & Static Analysis:** Automatically enforce code formatting, type safety, and security hygiene before peer review starts, freeing reviewers to focus on logic and edge cases.
3. **CI/CD Build Pipeline:** Acts as a non-negotiable DoD gate on every Pull Request—compiling, linting, and running all tests before blocking or allowing merge to `main`—guaranteeing every `Done` story stays potentially shippable.
