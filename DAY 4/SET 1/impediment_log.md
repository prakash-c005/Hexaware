# Set 1 – Day 3 Daily Stand-up & Impediment Log

## Day 3 Daily Stand-up Updates (3 Team Members)

1. **Dev 1 (Backend Engineer):**
   - **Yesterday:** Completed `T-101` (idempotent wallet-credit API & ledger schema) and merged PR to `main`.
   - **Today:** Implementing `T-201` (atomic P2P debit/credit locking) and unit tests.
   - **Impediment:** None.

2. **Dev 2 (Payments Integration Engineer):**
   - **Yesterday:** Started `T-102` (UPI gateway callback handler) and implemented webhook signature verification.
   - **Today:** Planned to run end-to-end callback tests against the payment partner sandbox.
   - **Impediment:** **Blocked** — Partner UPI sandbox webhook endpoint is returning `HTTP 503` since yesterday evening, preventing live callback verification on `T-102`.

3. **Dev 3 (Mobile UI Engineer):**
   - **Yesterday:** Finished `T-103` ("Add Money" mobile UI) and moved it to `In Review`.
   - **Today:** Picking up `T-202` (P2P recipient lookup & transfer confirmation UI).
   - **Impediment:** **Minor dependency** — Waiting on final compliance error-message copy from the Product Owner for failed KYC-limit transfers (`DW-04`), not blocking `T-202` today.

---

## Impediment Log

| ID | Raised On | Description | Impact | Owner | Escalation Path | Status | Resolution / Next Action |
| :--- | :---: | :--- | :--- | :--- | :--- | :---: | :--- |
| **IMP-01** | Day 3 | Partner UPI sandbox webhook returning `HTTP 503` | Blocks live callback test on `T-102` (`DW-01`) | Scrum Master | Partner Tech Support -> Payments Lead -> Engineering Manager | **In Progress** | Raised urgent vendor ticket; Dev 2 using local WireMock stub for `T-102` until sandbox recovers. |
| **IMP-02** | Day 3 | Missing compliance copy for KYC-limit error modal (`DW-04`) | Delays `DW-04` UI copy finalisation | Product Owner | Product Owner -> Legal/Compliance | **Open** | PO to supply approved wording before Day 4 stand-up (deferred when `DW-04` was swapped out Day 4). |
