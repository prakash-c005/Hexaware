# Set 1 – Sprint Retrospective Actions

## What Went Well
- Transparent Day 3 escalation of `IMP-01` allowed quick fallback to a mock stub without idling the backend team.
- Enforcing an equal-point scope swap (`5 SP` out, `5 SP` in) on Day 4 protected the Sprint Goal and prevented overtime or skipped tests.

## What to Improve
- External sandbox outages caused a 1-day stall because mock stubs were created reactively instead of upfront.
- Compliance/error-copy dependencies (`IMP-02`) were discovered mid-sprint instead of during Definition of Ready review.

## Action Items (with Owners)

| # | Action Item | Owner | Target Timeline |
| :---: | :--- | :--- | :--- |
| **1** | **Pre-build Payment Sandbox Mocks before Sprint Start:** Add WireMock/contract stubs for all external payment gateways before Day 1 of the next sprint. | **Backend Tech Lead (Dev 1)** | Before next Sprint Planning |
| **2** | **Add Compliance Copy Sign-off to DoR:** Attach approved compliance/error wording to all regulatory stories before Sprint Planning. | **Product Owner** | Before next Sprint Refinement |
