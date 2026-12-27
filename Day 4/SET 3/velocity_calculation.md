# Set 3 – Sprint Velocity Calculation (80% Done Story)

## Sprint 4 Completed-Points Table (End of Day 10)

| Story ID | Story Summary | Committed Points | Status at Sprint End | Meets DoD? | Points Counted Toward Velocity |
| :--- | :--- | :---: | :--- | :---: | :---: |
| **EL-101** | Course video player & progress tracking | 8 | Done | Yes | **8** |
| **EL-102** | Auto-graded quiz submission | 5 | Done | Yes | **5** |
| **EL-103** | Learner dashboard completion % | 5 | Done | Yes | **5** |
| **EL-104** | Quiz attempt history & score breakdown | 5 | **80% Done** *(In Review / QA pending)* | **No** | **0** |
| **EL-106** | Course bookmark / save for later | 2 | Done | Yes | **2** |
| **EL-107** | Certificate download *(swapped in for EL-105)* | 5 | Done | Yes | **5** |
| **Total** | | **30** | | | **25 Story Points** |

---

## Velocity Calculation
$$\text{Sprint 4 Velocity} = 8 + 5 + 5 + 0 + 2 + 5 = \mathbf{25\text{ Story Points}}$$
*(Committed: `30 SP` | Completed: `25 SP` | Completion Rate: `83.3%` | Carryover: `EL-104`)*

---

## How Partially Done Work (`80% Done`) Is Counted
1. **Strict "Done or Zero" Rule:** In Scrum, **0 story points** are credited for `EL-104` even though it is 80% done. Velocity only counts stories that are **100% Done** and satisfy the team's **Definition of Done (DoD)**.
2. **Why Partial Credit Is Prohibited:**
   - An 80%-done feature cannot be shipped to learners and delivers zero production value at launch.
   - Crediting partial points (e.g., `4 SP`) artificially inflates velocity, hides review/QA bottlenecks, and causes over-commitment in future sprints.
3. **Handling Carryover (`EL-104`):** `EL-104` returns to the Product Backlog for PO re-prioritisation in Sprint 5. The team estimates only the **remaining work** (e.g., `1–2 SP` for QA/fixes) for Sprint 5 planning, while Sprint 4's historical velocity remains **`25 SP`**.
