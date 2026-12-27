# Set 3 – Scope Change Impact Note & Blocked Developer Stand-up

## 1. Day 6 Scope Change Impact Analysis (`'Certificate Download'` Request)

### Situation on Day 6 (4 Working Days Left)
- **Sprint Progress:** `EL-101` (8 SP) is **Done**; `EL-102` (5 SP), `EL-103` (5 SP), and `EL-104` (5 SP) are **In Progress**; `EL-105` (5 SP) and `EL-106` (2 SP) are **To Do (Not Started)**.
- **New Request:** `EL-107` (*Certificate Download*, **5 SP**) — generate a downloadable PDF certificate with learner name, course title, completion date, and unique verification ID when progress hits 100%.

### What Can Be Swapped Out vs. What Must Wait
- **Adding `+5 SP` without removing work (`35 SP`) is unsafe:** Exceeds the 30-point velocity in the final 4 days and threatens both the Sprint Goal and Definition of Done.
- **Swapped In:** `EL-107` (*Basic Certificate Download PDF*, **5 SP**), provided it passes DoR on Day 6.
- **Swapped Out (Returned to Product Backlog):** `EL-105` (*Instructor Course Announcement Emails*, **5 SP**), because it has **not started**, is outside the Sprint Goal, and matches `EL-107` point-for-point (`30 - 5 + 5 = 30 SP`).
- **What Must Wait for Sprint 5:** `EL-105`, plus any extended certificate features (public QR verification portal, LinkedIn badge sharing, custom instructor templates). If `EL-107` lacks approved templates/specs on Day 6 (fails DoR), all of `EL-107` waits for Sprint 5.

### How the Sprint Goal Is Protected
1. **Core Goal Stories Untouched:** `EL-101`, `EL-102`, and `EL-103` remain top priority and are never displaced.
2. **Equal-Point Swap Rule:** New scope (`5 SP`) only enters by removing an unstarted non-goal item of equal size (`EL-105`, `5 SP`).
3. **Zero Compromise on DoD:** Automated tests, linting, security checks, and QA verification remain mandatory for `EL-107`.
4. **Joint Decision:** PO confirms business priority; Developers confirm feasibility within 4 days; Scrum Master safeguards process and quality.

---

## 2. Daily Stand-up (Blocked Developer on Missing API Contract) & Scrum Master Follow-up

### Developer's Stand-up Statement
- **Yesterday:** *"I finished building the Learner Dashboard completion-percentage UI components for `EL-103` using local mock JSON data and opened the UI unit-test PR."*
- **Today:** *"I planned to wire the dashboard widget to `/api/v1/enrollments/progress` and add integration tests."*
- **Impediment / Blocker:** *"I am **blocked** because the backend API contract for `/api/v1/enrollments/progress` is not finalised or published (response field names, pagination format, and rounding rules are undefined). Writing integration code without the schema risks rework."*

### Scrum Master's Follow-up Actions
1. **Log & Flag Immediately:** Keep the 15-minute Daily Scrum on time; log the blocker on the Impediment Log and mark `EL-103` as **Blocked** on the Jira board.
2. **Run Post-Stand-up Alignment (15 mins):** Pull Frontend Dev, Backend Dev, and QA (plus PO for rounding rules) into a quick post-stand-up huddle to freeze the JSON request/response schema.
3. **Unblock via OpenAPI Mock Contract:** Have Backend publish a versioned Swagger/OpenAPI contract + mock response by midday so Frontend works in parallel while backend persistence is completed.
4. **Avoid Idle Time:** Temporarily pair the Frontend Dev with QA on `EL-102` edge-case tests or PR reviews until midday.
5. **EOD Verification:** Confirm the contract is published by 4:00 PM, clear the `Blocked` flag on `EL-103`, and capture *"API contract required before Sprint Planning"* for the Retrospective.
