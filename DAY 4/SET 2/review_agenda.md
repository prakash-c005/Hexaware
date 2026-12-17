# Set 2 – Sprint Review Agenda & Acceptance-Criteria Demo Script

## Sprint Review Agenda (60 Minutes)
1. **00:00 – 00:05 | Welcome & Sprint Goal Recap** (Product Owner / Scrum Master) — Review committed `33 SP`, Sprint Goal, and mid-sprint payment sandbox outage (`IMP-AWC-01`).
2. **00:05 – 00:35 | Live Product Increment Demo** (Developers & QA) — Demonstrate working features in staging against Acceptance Criteria.
3. **00:35 – 00:48 | Stakeholder Feedback & Q&A** (Airline Ops, Customer Experience, PO) — Capture feedback as new Product Backlog items.
4. **00:48 – 00:55 | Velocity, Burndown & Risk Review** (Scrum Master) — Present completed points vs `33 SP` commitment and `AWC-03` live sandbox verification status.
5. **00:55 – 01:00 | Next Sprint Preview & Closure** (Product Owner) — Confirm priority of refined stories (`AWC-07`, `AWC-08A/B/C`).

---

## Demonstration Script Mapped to Acceptance Criteria

| Demo Step | Story | Action Performed in Staging | Expected Result Verified Against Acceptance Criteria |
| :---: | :--- | :--- | :--- |
| **1** | `AWC-06` | Enter a PNR departing in 30 hours, then a PNR departing in 12 hours. | **Given** departure >24h away, **Then** check-in blocked with countdown message; **Given** departure within 24h–60m, **Then** check-in proceeds. |
| **2** | `AWC-01` | Enter valid PNR `AI402X` + surname `Sharma` and select passenger. | **Given** valid booking, **When** submitted, **Then** eligible itinerary and passenger status display within 2 seconds. |
| **3** | `AWC-02` | Open seat map and inspect standard vs extra-legroom seats. | **Given** live inventory, **Then** occupied seats are disabled, standard seats show `$0`, and exit-row seats show upgrade price (`₹900`). |
| **4** | `AWC-03` | Select seat `12A` (`₹900`), trigger payment via WireMock/restored sandbox (approved & declined test cards). | **Given** payment approved, **Then** seat locks as `CONFIRMED`; **Given** card declined, **Then** clear retry message displays without locking seat. |
| **5** | `AWC-04` & `AWC-05` | Accept dangerous-goods declaration and tap `"Complete Check-in"`. | **Given** declaration checked, **Then** QR + PDF boarding pass generates and confirmation email arrives with seat `12A`. |
