# Set 2 – Written Asynchronous Stand-up & Comparison with Live Stand-up

## Written Asynchronous Stand-up (Distributed Across **IST `UTC+5:30`** & **EST `UTC-5:00`**)

> **#daily-standup — Sprint Day 6** *(Async Window: IST 10:00 AM – EST 10:00 AM)*
>
> - **Ananya (Backend — IST `UTC+5:30`):**
>   - **Yesterday:** Completed `AWC-01` PNR lookup error handling and merged PR `#142`.
>   - **Today:** Spinning up WireMock payment-gateway stub (`IMP-AWC-01`) so `AWC-03` payment callback flows can be tested locally.
>   - **Blocker / Handoff:** Live vendor sandbox still returning `502`. `@Marcus (EST)` — WireMock URL & OpenAPI mock spec will be pinned in Jira by 5:00 PM IST for your morning.
>
> - **Priya (QA Engineer — IST `UTC+5:30`):**
>   - **Yesterday:** Verified all Given/When/Then scenarios for `AWC-06` and `AWC-02` in staging.
>   - **Today:** Running `AWC-04` PDF/QR boarding pass layout tests on iOS & Android.
>   - **Blocker / Handoff:** None on `AWC-04`; awaiting `@Ananya`'s WireMock stub to run negative card-decline tests on `AWC-03`.
>
> - **Marcus (Frontend — EST `UTC-5:00`, posted 9:15 AM EST):**
>   - **Yesterday:** Built seat-upgrade checkout modal UI (`AWC-03`) and unit tests.
>   - **Today:** Connecting checkout UI to `@Ananya`'s WireMock payment stub and running end-to-end Cypress flows.
>   - **Blocker / Handoff:** Confirmed WireMock link works! Will open PR `#148` before EOD EST for IST review tomorrow morning.
>
> - **Scrum Master Summary (Posted 10:30 AM EST):**
>   - `IMP-AWC-01` vendor ticket escalated to Tier-2; WireMock workaround verified active across both time zones. Non-payment stories remain on track for Day 8 completion.

---

## Comparison: Written Async Stand-up vs. Live Stand-up

| Dimension | Written Asynchronous Stand-up | Live Synchronous Stand-up (15-min Call) |
| :--- | :--- | :--- |
| **Time-Zone Inclusivity** | High — nobody joins late at night or early morning across IST/EST (`10.5h` gap). | Low for wide time-zone gaps — forces one sub-team outside normal hours. |
| **Clarity & Audit Trail** | Written links, PR numbers, and handoff notes stay searchable in Slack/Teams. | Verbal updates are easily forgotten unless separate notes are captured. |
| **Blocker Resolution Speed** | Slower turnaround (hours between replies across time zones). | Immediate real-time clarification and pairing right after the call. |
| **Team Rapport & Engagement** | Lower personal connection; easier to skim past subtle tone/frustration. | Builds stronger team cohesion, energy, and shared ownership. |
| **Best Practice** | Ideal for distributed teams with `< 2h` overlap; pair with 2–3 overlapping sync huddles weekly. | Ideal for co-located teams or teams sharing `>= 4` overlapping work hours. |
