# Set 2 – Sprint Plan, Capacity, DoR Check & Backlog Refinement

**Business Scenario:** An airline's web check-in team is mid-sprint when the **payment-gateway sandbox** needed for the seat-upgrade story becomes unavailable.

---

## 1. Team Capacity Calculation & Sprint Commitment
- **Team Size:** `6` members
- **Available Working Days:** `8` working days
- **Focus Factor:** `70%` (`0.70`)

$$\text{Total Ideal Person-Days} = 6 \times 8 = 48\text{ person-days}$$
$$\text{Effective Focus Capacity} = 48 \times 0.70 = \mathbf{33.6\text{ effective person-days}}$$
*(At 8 hours/day: $33.6 \times 8 = \mathbf{268.8\text{ effective engineering hours}}$)*

**Committed Points:** **`33 Story Points`** (`32–34 SP` range, keeping a small integration risk buffer).

---

## 2. Sprint Goal, Selected Stories & Definition of Ready (DoR) Check

### Sprint Goal
> **"Enable domestic passengers to complete web check-in (`AWC-01`), download mobile boarding passes (`AWC-02`), and purchase paid seat upgrades (`AWC-03`) reliably within 24 hours of flight departure."**

### Selected Stories & DoR Check Table (Committed = 33 SP)

| ID | User Story | SP | INVEST? | Acceptance Criteria (G/W/T)? | Dependencies Ready? | UX & Test Data Ready? | DoR Status |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **AWC-01** | PNR & last-name booking lookup + passenger check-in eligibility check | 5 | Pass | Yes | Airline PSS read API ready | Mock PNRs + UI ready | **Ready** |
| **AWC-02** | Interactive seat map displaying free & paid seats | 5 | Pass | Yes | Seat inventory API ready | Figma seat-map icons ready | **Ready** |
| **AWC-03** | Paid seat-upgrade checkout via payment gateway | 8 | Pass | Yes | Payment sandbox credentials provisioned pre-sprint | Checkout UI & test cards ready | **Ready** *(at planning)* |
| **AWC-04** | Mobile QR & PDF boarding pass generation | 5 | Pass | Yes | Barcode service ready | PDF template approved | **Ready** |
| **AWC-05** | Dangerous-goods declaration & check-in confirmation email | 5 | Pass | Yes | Email SMTP template ready | Legal copy signed off | **Ready** |
| **AWC-06** | Check-in window validation (24h to 60m prior to departure) | 5 | Pass | Yes | Flight departure-time feed ready | Timezone test cases ready | **Ready** |

---

## 3. Backlog Refinement Session (Top 5 Next-Sprint Stories & Oversized Story Split)

| ID | Story Summary | Initial Estimate | Refinement Outcome |
| :--- | :--- | :---: | :--- |
| **AWC-07** | Multi-passenger group check-in (up to 6 passengers on one PNR) | 5 SP | Kept as-is (`5 SP`) |
| **AWC-08** | **Oversized:** International passport/visa verification, excess baggage calculation, and baggage-fee payment | **13 SP** | **Split vertically into `AWC-08A`, `AWC-08B`, `AWC-08C`** |
| **AWC-09** | Apple Wallet & Google Wallet boarding pass export | 5 SP | Kept as-is (`5 SP`) |
| **AWC-10** | Frequent-flyer tier auto-waiver for preferred seats | 3 SP | Kept as-is (`3 SP`) |
| **AWC-11** | Self-service check-in cancellation (offload passenger before gate close) | 5 SP | Kept as-is (`5 SP`) |

### Vertical Split & Re-Estimation of `AWC-08` (`13 SP` -> `5 + 3 + 5 SP`)

| Split ID | Vertically Sliced User Story | Re-Estimated Size | Why This Split Works |
| :--- | :--- | :---: | :--- |
| **AWC-08A** | As an international passenger, I want to enter and validate my passport and visa details during web check-in, so that I comply with border checks. | **5 SP** | Delivers independent API + UI validation for international compliance. |
| **AWC-08B** | As a passenger, I want to select extra checked bags and see the exact excess-baggage fee calculated by route and tier, so that I know total charges before paying. | **3 SP** | Independent fare-rule calculation and UI summary without payment coupling. |
| **AWC-08C** | As a passenger, I want to pay for extra checked bags online and receive an updated baggage allowance receipt on my boarding pass, so that I avoid airport queues. | **5 SP** | Isolates payment gateway integration and receipt update cleanly. |

**Refined Total:** `5 + (5 + 3 + 5) + 5 + 3 + 5 = 31 Story Points`.
