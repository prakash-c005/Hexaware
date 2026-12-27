# Set 1 – 10-Day Sprint Burndown Chart & Trend Analysis

## Completed-Points & Remaining-Points Table (Committed = 23 SP)

| Sprint Day | Ideal Remaining (SP) | Completed Today (SP) | Actual Remaining (SP) | Daily Notes |
| :---: | :---: | :---: | :---: | :--- |
| **Day 0** | 23.0 | 0 | **23** | Sprint Planning complete (`23 SP` committed) |
| **Day 1** | 20.7 | 0 | **23** | Environment & schema design in progress |
| **Day 2** | 18.4 | 3 | **20** | First ledger & UI subtasks finished |
| **Day 3** | 16.1 | 0 | **20** | `IMP-01` UPI sandbox `503` stalled `DW-01` testing |
| **Day 4** | 13.8 | 2 | **18** | Scope swap (`-DW-04/05`, `+DW-06`); total stays 23 SP |
| **Day 5** | 11.5 | 5 | **13** | Sandbox restored; `DW-01` integration catches up |
| **Day 6** | 9.2 | 3 | **10** | `DW-01` (`8 SP`) fully Done; `DW-02` in review |
| **Day 7** | 6.9 | 2 | **8** | `DW-02` (`5 SP`) completed |
| **Day 8** | 4.6 | 3 | **5** | `DW-03` (`5 SP`) completed; `DW-06` in QA |
| **Day 9** | 2.3 | 3 | **2** | `DW-06` bug fixes & regression checks |
| **Day 10** | 0.0 | 2 | **0** | `DW-06` (`5 SP`) verified Done; **23/23 SP completed** |

---

## Sprint Burndown Chart

```mermaid
xychart-beta
    title "Set 1 Sprint Burndown (Ideal vs Actual Remaining SP)"
    x-axis [D0, D1, D2, D3, D4, D5, D6, D7, D8, D9, D10]
    y-axis "Remaining Story Points" 0 --> 25
    line [23, 20.7, 18.4, 16.1, 13.8, 11.5, 9.2, 6.9, 4.6, 2.3, 0]
    line [23, 23, 20, 20, 18, 13, 10, 8, 5, 2, 0]
```

---

## Trend Interpretation
1. **Days 0–4 (Above Ideal Line / Plateau):** Progress initially lagged behind the ideal line (`20 SP` vs `16.1 SP` on Day 3) due to Day 1 design ramp-up, the Day 3 UPI sandbox outage (`IMP-01`), and the Day 4 scope-swap alignment.
2. **Days 5–6 (Rapid Catch-up):** Once the Scrum Master unblocked testing via a local WireMock stub and the sandbox recovered, the team closed `DW-01` (`8 SP`), converging back onto the ideal burndown slope (`10 SP` vs `9.2 SP`).
3. **Days 7–10 (Steady Convergence to Zero):** With clear priorities and zero further scope creep after Day 4, remaining work burned down steadily (`8 -> 5 -> 2 -> 0 SP`), achieving **100% of the Sprint Goal (`23 SP`)** on Day 10.
