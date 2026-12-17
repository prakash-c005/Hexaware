# Set 2 – Impediment Log & Scrum Master Removal Plan

## Impediment Log

| Field | Details |
| :--- | :--- |
| **Impediment ID** | `IMP-AWC-01` |
| **Description** | The external payment-gateway test sandbox (`sandbox.paygate.example`) required for end-to-end testing of **AWC-03 (Paid Seat Upgrade)** is returning `502 Bad Gateway` / unreachable mid-sprint. |
| **Impact** | Blocks live integration and QA verification of `AWC-03` (`8 SP`); risks failing the paid seat-upgrade portion of the Sprint Goal if unresolved before Day 7. |
| **Owner** | **Scrum Master** *(technical workaround co-owned with Backend Lead)* |
| **Escalation Path** | Tier-1 Payment Vendor Support -> Airline Payments Platform Team -> Vendor Account Manager / VP Engineering |
| **Expected Resolution** | Local WireMock payment stub active within **4 hours**; live vendor sandbox restored within **24–48 hours** (by Day 6 EOD). |
| **Current Status** | **Active — Escalated (Workaround In Progress)** |

---

## How the Scrum Master Removes the Impediment
1. **Immediate Triage (Within 30 mins):** Verify with the Backend Dev whether the failure is a local firewall/expired credential issue or a vendor-wide sandbox outage.
2. **Escalate Along Defined Path:** Raise a Severity-1 ticket with the payment vendor and alert the internal Payments Platform Lead to track SLA recovery.
3. **Unblock Development via Contract Stub:** Convene a 15-minute alignment huddle to deploy a **WireMock payment-gateway stub** matching the OpenAPI contract (`200 Approved`, `402 Declined`, `504 Timeout` cases) so Frontend, Backend, and QA continue `AWC-03` immediately.
4. **Re-sequence Work & Protect Goal:** Prioritise closing non-blocked stories (`AWC-01`, `AWC-02`, `AWC-04`, `AWC-05`, `AWC-06`) to 100% DoD while testing `AWC-03` against the stub; run a live sandbox smoke test once restored (or hold a PO contingency decision if downtime exceeds 48 hours).
