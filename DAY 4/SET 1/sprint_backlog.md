# Set 1 – Sprint Backlog, Task Breakdown & Mid-Sprint Re-Prioritisation

**Business Scenario:** A fintech team of 5 developers is in a 10-day sprint. Previous sprint velocities were **21, 24, and 23 story points**. On Day 4, the business asks for a **`refund-to-wallet`** feature.

---

## 1. Average Velocity Calculation
$$\text{Average Velocity} = \frac{21 + 24 + 23}{3} = \frac{68}{3} = 22.67 \approx \mathbf{23\text{ Story Points}}$$

---

## 2. Supplied Product Backlog & Initial Sprint Selection (Committed = 23 SP)

| ID | User Story | Priority | Story Points | Selected for Sprint? |
| :--- | :--- | :---: | :---: | :--- |
| **DW-01** | As a customer, I want to add money to my wallet via UPI or debit card, so that I have balance for payments. | Must-Have | 8 | **Yes** |
| **DW-02** | As a customer, I want to transfer money peer-to-peer using a mobile number, so that I can pay contacts instantly. | Must-Have | 5 | **Yes** |
| **DW-03** | As a customer, I want to view my wallet transaction history with downloadable receipts, so that I can track spending. | Must-Have | 5 | **Yes** |
| **DW-04** | As a compliance officer, I want KYC tier limits enforced on transfers, so that regulatory caps are never exceeded. | Should-Have | 3 | **Yes** *(Swapped out Day 4)* |
| **DW-05** | As a customer, I want to receive a low-balance alert when my wallet drops below ₹500, so that payments do not fail. | Could-Have | 2 | **Yes** *(Swapped out Day 4)* |
| **DW-06** | As a customer, I want merchant refunds credited directly to my digital wallet, so that I can reuse funds instantly. | New (Day 4) | 5 | **Swapped In Day 4** |
| **DW-07** | As a customer, I want to pay utility bills directly from my wallet balance, so that I manage bills in one app. | Could-Have | 8 | No (Backlog) |

**Total Committed:** `8 + 5 + 5 + 3 + 2 = 23 Story Points`

### Measurable Sprint Goal
> **"Deliver end-to-end wallet funding (`DW-01`), P2P transfers (`DW-02`), and verifiable transaction receipts (`DW-03`) with zero ledger discrepancies and 100% pass rate on payment integration tests by Day 10."**

---

## 3. Task Breakdown (3 Selected Stories) & Sprint Board

| Story ID | Task ID | Task Description | Owner | Estimate (hrs) |
| :--- | :--- | :--- | :--- | :---: |
| **DW-01** (8 SP) | `T-101` | Design idempotent wallet-credit API & ledger entry schema | Dev 1 (Backend) | 8h |
| | `T-102` | Integrate UPI / debit card payment gateway callback handler | Dev 2 (Backend) | 10h |
| | `T-103` | Build "Add Money" mobile UI + amount validation & error states | Dev 3 (Mobile) | 8h |
| | `T-104` | Write unit & integration tests (timeout, duplicate callback cases) | Dev 4 / QA | 6h |
| **DW-02** (5 SP) | `T-201` | Implement atomic P2P debit/credit transaction service with row lock | Dev 1 (Backend) | 8h |
| | `T-202` | Build recipient lookup & transfer confirmation screen | Dev 3 (Mobile) | 6h |
| | `T-203` | Concurrency & insufficient-balance QA test suite | Dev 5 / QA | 6h |
| **DW-03** (5 SP) | `T-301` | Create paginated transaction-history query API & PDF receipt generator | Dev 2 (Backend) | 8h |
| | `T-302` | Build Transaction History feed + filter & receipt download UI | Dev 3 (Mobile) | 6h |
| | `T-303` | Verify pagination, timezone formatting, and receipt accuracy | Dev 5 / QA | 4h |

### Sprint Board Snapshot (End of Day 3)

| **To Do** | **In Progress** | **In Review** | **Done** |
| :--- | :--- | :--- | :--- |
| - `T-202`: Recipient lookup UI (6h)<br>- `T-203`: Concurrency QA suite (6h)<br>- `T-301`: History API & PDF (8h)<br>- `T-302`: History UI (6h)<br>- `T-303`: History QA (4h)<br>- `DW-04`, `DW-05` tasks (unstarted) | - `T-102`: UPI gateway callback (10h)<br>- `T-104`: Gateway timeout tests (6h)<br>- `T-201`: Atomic P2P service (8h) | - `T-103`: Add Money mobile UI (8h) | - `T-101`: Idempotent credit API & ledger schema (8h) |

---

## 4. Day 4 Re-Prioritisation After `Refund-to-Wallet` Request
- **What Is Added:** `DW-06` (*Refund-to-Wallet* — **5 SP**).
- **What Is Removed:** `DW-04` (*KYC tier limit enforcement* — **3 SP**) + `DW-05` (*Low-balance alert* — **2 SP**) = **5 SP** returned to Product Backlog (both unstarted and non-blocking to the core Sprint Goal).
- **Net Sprint Commitment:** `23 - 5 + 5 = 23 Story Points`.
- **Who Decides:** **Product Owner** decides business priority (*what* swaps in/out); **Developers** validate feasibility and effort (`5 SP`) within the remaining 6 days; **Scrum Master** facilitates the trade-off and protects the Sprint Goal and Definition of Done.
