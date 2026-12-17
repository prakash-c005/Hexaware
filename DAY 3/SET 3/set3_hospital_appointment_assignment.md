# Day 3 Assignment — Set 3: Hospital Appointment Booking Application

**Business Scenario:** A hospital group wants a mobile application for booking, rescheduling and cancelling doctor appointments, with reminder notifications.

---

## Task 1: Product Vision Statement & Stakeholder Mapping

### Product Vision Statement
> **For** patients and hospital clinical staff **who** experience long call-wait times, scheduling conflicts, and missed appointments, **the** Hospital Appointment Booking Mobile Application **is a** self-service mobile healthcare scheduling platform **that** enables real-time doctor discovery, instant appointment booking, seamless rescheduling/cancellation, and automated multi-channel reminders. **Unlike** manual phone-based front-desk booking, **our product** synchronises directly with live doctor schedules to prevent double-bookings and reduce patient no-shows across all hospital branches.

### Stakeholder Mapping
Every stakeholder is mapped to one of the four Scrum/Project roles (**Product Owner**, **Scrum Master**, **Developer**, or **Customer**):

| Stakeholder | Role Description | Mapped Scrum Role |
| :--- | :--- | :--- |
| **Hospital Group Director / Product Manager** | Owns product roadmap, ROI, compliance alignment, and backlog prioritisation | **Product Owner** |
| **Agile Coach / Delivery Lead** | Facilitates Scrum events, removes team impediments, and safeguards Scrum practices | **Scrum Master** |
| **Mobile App Engineers (iOS / Android)** | Build the patient and doctor mobile UI, booking flows, and push notification handling | **Developer** |
| **Backend & Integration Engineers** | Build appointment APIs, slot-locking concurrency logic, and HIS/EHR schedule sync | **Developer** |
| **QA / Test Engineers** | Write automated tests, verify acceptance criteria, and validate edge cases (e.g. slot conflicts) | **Developer** |
| **UI/UX Designer** | Designs accessible mobile screens, booking flows, and error states | **Developer** |
| **Patients** | End users booking, rescheduling, cancelling appointments, and receiving reminders | **Customer** |
| **Doctors / Physicians** | Users managing consultation availability, slot durations, and leave blocks | **Customer** |
| **Hospital Receptionists & Operations Admin** | Front-desk/clinic staff monitoring clinic schedules and handling emergency overrides | **Customer** |

> [!NOTE]
> In Scrum, all cross-functional specialists who build and verify the product increment (Engineers, QA, UX Designers) belong to the **Developer** role, while external and internal end-users/beneficiaries represent the **Customer**.

---

## Task 2: Epics & User Stories (12 User Stories across 4 Epics)

The user stories below reflect the final **INVEST-compliant** backlog (see Task 3 for the initial drafts that failed Independent/Testable and their rewrites).

### Epic 1: Appointment Booking (`EP-1`)
- **US-01:** As a patient, I want to search and filter doctors by specialty, hospital branch, and available date, so that I can quickly find a suitable doctor for my visit.
- **US-02:** As a patient, I want to view real-time available time slots for a selected doctor and book an appointment, so that I can confirm my consultation without calling the hospital.
- **US-03:** As a patient, I want to receive an immediate on-screen booking confirmation with a unique booking reference ID within 3 seconds of submitting a valid slot, so that I have verifiable proof of my appointment.

### Epic 2: Appointment Rescheduling and Cancellation (`EP-2`)
- **US-04:** As a patient, I want to reschedule an upcoming appointment to another open slot with the same doctor at least 4 hours before the visit, so that I can adjust my schedule without losing my consultation.
- **US-05:** As a patient, I want to cancel an upcoming appointment at least 2 hours before the scheduled time and have the slot immediately released, so that I am not marked as a no-show and other patients can book it.
- **US-06:** As a patient, I want to view the exact cancellation cutoff rule and any applicable fee before confirming a cancellation, so that I can make an informed decision before releasing my slot.

### Epic 3: Reminders and Notifications (`EP-3`)
- **US-07:** As a patient, I want to receive an automated push notification and SMS reminder 24 hours before my scheduled appointment, so that I do not forget my visit.
- **US-08:** As a patient, I want to receive a follow-up reminder 2 hours before my appointment with the clinic address and doctor's room number, so that I arrive at the right location on time.
- **US-09:** As a patient, I want to toggle my appointment reminder channels (push notification, SMS, or email) in my profile settings, so that I receive reminders through my preferred channel.

### Epic 4: Doctor Schedule Management (`EP-4`)
- **US-10:** As a doctor, I want to publish and update my weekly recurring consultation hours and slot durations (15 or 30 minutes) per hospital branch, so that only valid times appear for patient booking.
- **US-11:** As a doctor, I want to block specific dates or time ranges as unavailable and automatically trigger rebooking notifications for any affected confirmed appointments, so that patients are not booked into unavailable slots.
- **US-12:** As a hospital operations admin, I want to view and override doctor schedules across clinics during unexpected absences, so that clinic capacity remains accurate and patients can be reassigned promptly.

---

## Task 3: INVEST Review & Story Rewrites

### INVEST Review Table (Initial Drafts)
Legend: **I** = Independent, **N** = Negotiable, **V** = Valuable, **E** = Estimable, **S** = Small, **T** = Testable

| ID | Summary (Draft Reviewed) | I | N | V | E | S | T | Status & Finding |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **US-01** | Search & filter doctors by specialty, branch, date | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-02** | View real-time slots & book an appointment | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-03** | *Draft:* Book slot, get instant confirmation & SMS reminders fast/user-friendly | **Fail** | Pass | Pass | **Fail** | **Fail** | **Fail** | **Needs Rewrite** — Coupled to SMS reminders (`EP-3`) & uses vague terms ("fast", "user-friendly") |
| **US-04** | Reschedule appointment to another open slot (>= 4h before) | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-05** | Cancel appointment (>= 2h before) & release slot | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-06** | *Draft:* See clear cancellation policy & easy refund/waiver | Pass | Pass | Pass | **Fail** | Pass | **Fail** | **Needs Rewrite** — "Clear" and "easy" are untestable; mixes payment refund logic |
| **US-07** | 24-hour automated push & SMS appointment reminder | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-08** | 2-hour follow-up reminder with clinic address & room | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-09** | *Draft:* Manage notification preferences & configure doctor shift-cancel alerts | **Fail** | Pass | Pass | **Fail** | **Fail** | Pass | **Needs Rewrite** — Bundles patient preferences with doctor/admin alerts (`EP-4`) |
| **US-10** | Publish/update weekly doctor hours & slot durations | Pass | Pass | Pass | Pass | Pass | Pass | Ready |
| **US-11** | *Draft:* Block leave dates quickly for a good patient experience | Pass | Pass | Pass | **Fail** | Pass | **Fail** | **Needs Rewrite** — "Quickly" and "good experience" are not objectively testable |
| **US-12** | Admin view/override doctor schedules across clinics | Pass | Pass | Pass | Pass | Pass | Pass | Ready |

### Rewritten Stories (Fixing Independent & Testable Failures)

1. **US-03 (Failed: Independent & Testable)**
   - **Before:** *"As a patient, I want to book an appointment, get an instant confirmation, and automatically receive SMS reminders in a fast and user-friendly way."*
   - **Issue:** Not **Independent** (bundles booking confirmation with the Reminders epic) and not **Testable** ("fast and user-friendly" has no measurable threshold).
   - **After (Rewritten):** *"As a patient, I want to receive an immediate on-screen booking confirmation with a unique booking reference ID within 3 seconds of submitting a valid slot, so that I have verifiable proof of my appointment."*

2. **US-06 (Failed: Testable)**
   - **Before:** *"As a patient, I want to see clear cancellation policy details and get an easy refund or fee waiver if applicable, so that I am not confused about charges."*
   - **Issue:** Not **Testable** ("clear" and "easy" cannot be objectively verified in QA) and introduces out-of-scope payment refund processing.
   - **After (Rewritten):** *"As a patient, I want to view the exact cancellation cutoff rule and any applicable fee before confirming a cancellation, so that I can make an informed decision before releasing my slot."*

3. **US-09 (Failed: Independent)**
   - **Before:** *"As a patient, I want to manage my notification preferences (push, SMS, email) and also configure doctor schedule alerts when doctors cancel shifts, so that all notifications work together."*
   - **Issue:** Not **Independent** (depends on Doctor Schedule Management workflows and combines two distinct user personas).
   - **After (Rewritten):** *"As a patient, I want to toggle my appointment reminder channels (push notification, SMS, or email) in my profile settings, so that I receive reminders through my preferred channel."*

4. **US-11 (Failed: Testable)**
   - **Before:** *"As a doctor, I want to block off leave or emergency dates in my calendar quickly so that patients have a good experience."*
   - **Issue:** Not **Testable** ("quickly" and "good experience" lack observable system outcomes for affected slots).
   - **After (Rewritten):** *"As a doctor, I want to block specific dates or time ranges as unavailable and automatically trigger rebooking notifications for any affected confirmed appointments, so that patients are not booked into unavailable slots."*

---

## Task 4: Given / When / Then Acceptance Criteria (Booking & Cancellation Stories)

### US-01: Search and Filter Doctors
- **Scenario 1 — Successful filter by specialty, branch, and date**
  - **Given** a logged-in patient is on the "Find a Doctor" screen
  - **When** the patient selects specialty `"Cardiology"`, branch `"City Central"`, and date `"2026-10-20"`
  - **Then** the app displays only active Cardiology doctors at City Central who have at least one open slot on `2026-10-20`.
- **Scenario 2 — No matching doctors available**
  - **Given** a logged-in patient selects filters for which no doctor has open slots on that date
  - **When** the search executes
  - **Then** the app displays an empty-state message `"No available doctors found for the selected filters"` and suggests the next available date.

### US-02: View Real-Time Slots & Book Appointment (Includes `'slot already taken'` case)
- **Scenario 1 — Successful booking of an open slot**
  - **Given** a patient is viewing Dr. Rao's schedule for `2026-10-20` and slot `10:30 AM` is `AVAILABLE`
  - **When** the patient selects `10:30 AM` and taps `"Confirm Booking"`
  - **Then** the backend atomically marks the slot as `BOOKED` for that patient, creates an appointment record with status `CONFIRMED`, and removes `10:30 AM` from other users' available slots.
- **Scenario 2 — Negative / Concurrency Case: Slot Already Taken**
  - **Given** a patient opened Dr. Rao's schedule when slot `10:30 AM` appeared available, and another patient booked `10:30 AM` milliseconds earlier
  - **When** the first patient taps `"Confirm Booking"` for `10:30 AM`
  - **Then** the system rejects the booking request (`HTTP 409 Conflict`), does **not** create a duplicate appointment, displays the message `"This slot was just taken. Please choose another available time."`, and refreshes the slot list in real time.

### US-03: Immediate Booking Confirmation Screen
- **Scenario 1 — Confirmation displayed with reference ID**
  - **Given** a patient's booking transaction for `10:30 AM` succeeds
  - **When** the server returns the confirmed appointment response
  - **Then** within 3 seconds the app displays the confirmation screen showing a unique Booking Reference ID (e.g., `APT-20261020-8421`), doctor name, branch, date, time, and a `"View My Appointments"` button.

### US-04: Reschedule an Appointment (Includes `'slot already taken'` case)
- **Scenario 1 — Valid reschedule (>= 4 hours before visit)**
  - **Given** a patient has a `CONFIRMED` appointment at `2:00 PM` and current time is more than 4 hours prior
  - **When** the patient selects `"Reschedule"`, picks an open `4:30 PM` slot with the same doctor, and confirms
  - **Then** the `4:30 PM` slot is marked `BOOKED`, the original `2:00 PM` slot is atomically released back to `AVAILABLE`, and the appointment status updates with the new timestamp.
- **Scenario 2 — Reschedule blocked inside 4-hour cutoff**
  - **Given** a patient's confirmed appointment starts in 2 hours
  - **When** the patient opens the appointment details
  - **Then** the `"Reschedule"` button is disabled with the message `"Rescheduling is unavailable within 4 hours of the appointment."`
- **Scenario 3 — Target reschedule slot already taken**
  - **Given** the patient selects `4:30 PM` to reschedule into, and another patient books `4:30 PM` before confirmation
  - **When** the patient confirms the reschedule
  - **Then** the system displays `"Selected slot is already taken"`, keeps the original `2:00 PM` appointment intact, and refreshes open slots.

### US-05: Cancel an Appointment
- **Scenario 1 — Valid cancellation (>= 2 hours before visit)**
  - **Given** a patient has a `CONFIRMED` appointment starting more than 2 hours from now
  - **When** the patient taps `"Cancel Appointment"` and confirms `"Yes, Cancel"`
  - **Then** the appointment status changes to `CANCELLED`, the slot becomes `AVAILABLE` for other patients within 2 seconds, and a cancellation timestamp is recorded.
- **Scenario 2 — Late cancellation attempt (< 2 hours before visit)**
  - **Given** a patient's appointment starts in 45 minutes
  - **When** the patient taps `"Cancel Appointment"`
  - **Then** the app warns `"Self-service cancellation closes 2 hours before your visit. Please call the hospital desk to cancel."` and does not auto-cancel without policy acknowledgement.

### US-06: Display Cancellation Cutoff Policy Before Confirming
- **Scenario 1 — Policy and fee summary shown on confirmation modal**
  - **Given** a patient initiates cancellation on an upcoming `CONFIRMED` appointment
  - **When** the cancellation confirmation modal opens
  - **Then** the modal displays the hospital's exact cutoff window (`"Free cancellation up to 2 hours before appointment"`), the applicable fee (`"$0"` or configured late fee), and requires an explicit tap on `"Confirm Cancellation"` before modifying the booking.

---

## Task 5: Prioritisation (Business Value vs Effort), Planning Poker & Story Point vs Hour

### 1. Business Value vs Effort Prioritisation
Scale: **Business Value** (1–10, 10 = highest patient/hospital impact) | **Effort** (Fibonacci Story Points: 1, 2, 3, 5, 8, 13) | **Priority Score** = `Value / Effort`

| Rank | ID | Story Summary | Epic | Business Value (1–10) | Effort (SP) | Value / Effort | Priority Tier |
| :---: | :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **1** | **US-03** | Immediate booking confirmation with reference ID | Booking | 9 | 2 | 4.50 | **Highest (P1)** |
| **2** | **US-06** | Show exact cancellation cutoff rule & fee before cancel | Reschedule/Cancel | 7 | 2 | 3.50 | **High (P2)** |
| **3** | **US-01** | Search & filter doctors by specialty, branch, date | Booking | 10 | 3 | 3.33 | **Highest (P1)** |
| **4** | **US-05** | Cancel appointment & immediately release slot | Reschedule/Cancel | 9 | 3 | 3.00 | **Highest (P1)** |
| **5** | **US-10** | Doctor publishes weekly recurring hours & slot durations | Doctor Schedule | 9 | 3 | 3.00 | **Highest (P1)** |
| **6** | **US-02** | View real-time slots & book with conflict protection | Booking | 10 | 5 | 2.00 | **Highest (P1)** |
| **7** | **US-04** | Reschedule appointment atomically (>= 4h cutoff) | Reschedule/Cancel | 8 | 5 | 1.60 | **High (P2)** |
| **8** | **US-07** | 24-hour automated push & SMS reminder | Reminders | 8 | 5 | 1.60 | **High (P2)** |
| **9** | **US-08** | 2-hour reminder with clinic address & room number | Reminders | 6 | 3 | 2.00 | **Medium (P3)** |
| **10** | **US-09** | Patient notification channel preferences | Reminders | 5 | 3 | 1.67 | **Medium (P3)** |
| **11** | **US-11** | Doctor blocks leave dates & triggers rebook alerts | Doctor Schedule | 8 | 8 | 1.00 | **Medium (P3)** |
| **12** | **US-12** | Admin overrides doctor schedules across clinics | Doctor Schedule | 6 | 5 | 1.20 | **Low (P4)** |

> **Total Backlog Size:** `2 + 2 + 3 + 3 + 3 + 5 + 5 + 5 + 3 + 3 + 8 + 5 = 47 Story Points`
> **Note on Rank vs Must-Have:** `US-02` (Value 10) and `US-10` (Value 9) are foundational MVP dependencies for Sprint 1 alongside `US-01`, `US-03`, and `US-05` (`16 SP` total for Sprint 1 MVP).

---

### 2. Planning Poker Round Summary
**Reference Story Chosen:** `US-01` (Search & Filter Doctors) = **3 Story Points** (well-understood API query + filter UI, minimal edge-case risk).

**Team Participants:** Backend Dev (`Dev-B`), Mobile Dev (`Dev-M`), QA Engineer (`QA`), UI/UX Designer (`UX`)

| Story ID | Round 1 Votes (`Dev-B`, `Dev-M`, `QA`, `UX`) | Outlier Discussion | Round 2 Consensus |
| :--- | :---: | :--- | :---: |
| **US-01** | `3, 3, 3, 3` | Immediate consensus (Baseline reference story). | **3 SP** |
| **US-02** | `3, 5, 8, 5` | **Outlier (`Dev-B: 3` vs `QA: 8`):** `Dev-B` estimated simple CRUD, whereas `QA` highlighted distributed slot-locking/concurrency (`slot already taken` race condition) and real-time refresh testing. Team agreed on moderate-high complexity. | **5 SP** |
| **US-03** | `2, 2, 2, 2` | Straightforward confirmation screen + reference ID rendering. | **2 SP** |
| **US-04** | `5, 5, 5, 3` | Atomic swap of old/new slot + 4h cutoff validation. `UX` aligned to 5 after seeing error-state flows. | **5 SP** |
| **US-05** | `3, 3, 3, 3` | Status transition + slot release + cutoff check. | **3 SP** |
| **US-06** | `2, 1, 2, 2` | Static/config-driven policy modal before confirmation. | **2 SP** |
| **US-07** | `5, 5, 8, 5` | **Outlier (`QA: 8`):** `QA` noted SMS gateway retries and timezone handling; backend already has a scheduled job template, so team settled on 5. | **5 SP** |
| **US-08** | `3, 3, 3, 3` | Reuses `US-07` reminder pipeline with room/address payload. | **3 SP** |
| **US-09** | `3, 2, 3, 3` | Profile toggle persistence + opt-in/out check in notification worker. | **3 SP** |
| **US-10** | `3, 3, 3, 3` | Recurring weekly schedule generation logic. | **3 SP** |
| **US-11** | `5, 8, 8, 5` | **Outlier (`Dev-M/QA: 8`):** Blocking dates affects already-booked patients and triggers bulk notifications + edge-case testing. | **8 SP** |
| **US-12** | `5, 5, 5, 3` | Multi-clinic admin permission checks + audit trail logging. | **5 SP** |

---

### 3. How a Story Point Differs from an Hour

| Dimension | Story Point | Hour (Time-Based Estimate) |
| :--- | :--- | :--- |
| **What it measures** | **Relative size** combining complexity, effort, risk, and uncertainty compared to a baseline story (`US-01 = 3 SP`). | **Absolute elapsed clock time** required by a specific individual to complete a task. |
| **Person-independence** | Shared across the whole Scrum team regardless of who picks up the story (senior vs junior). | Varies drastically depending on who executes the work and their familiarity with the code. |
| **Uncertainty & Risk** | Naturally absorbs unknowns (e.g., race conditions, 3rd-party SMS APIs) via non-linear Fibonacci scaling (`1, 2, 3, 5, 8, 13`). | Encourages false precision (e.g., "6.5 hours") and breaks down when unexpected blockers or meetings occur. |
| **Planning Purpose** | Measures sustainable **team velocity** over sprints to forecast release dates objectively. | Often misread as a strict deadline, leading to pressure, cut corners, or padded estimates. |

---

## Task 6: Publishing in JIRA & DoR / DoD Checklists

### Published Backlog in JIRA (`HABA` — Hospital Appointment Booking Application)
The complete prioritised backlog has been published in Jira under project **`Hospital Appointment Booking Application`** (key: **`HABA`**):
- **Epics (`HABA-1` to `HABA-4`):**
  - `HABA-1`: Appointment Booking (`EP1-Booking`)
  - `HABA-2`: Appointment Rescheduling and Cancellation (`EP2-Reschedule-Cancel`)
  - `HABA-3`: Reminders and Notifications (`EP3-Reminders`)
  - `HABA-4`: Doctor Schedule Management (`EP4-Doctor-Schedule`)
- **User Stories (`HABA-5` to `HABA-16`):** All 12 stories imported with Story Points (`47 SP` total), Priorities (`Highest`, `High`, `Medium`, `Low`), Epic labels, and Given / When / Then acceptance criteria on the Booking and Rescheduling/Cancellation stories (`US-01`–`US-06`).
- **Active Sprint (`HABA Sprint 1`):** Top-priority Sprint 1 MVP stories (`HABA-5` `US-01`, `HABA-6` `US-02`, `HABA-7` `US-03`, `HABA-9` `US-05`, `HABA-14` `US-10` — **`16 SP`**) started on the Scrum board with columns **`To Do | In Progress | In Review | Done`**.
- **Submitted Evidence:** JIRA Board screenshot (`Board` tab showing `HABA Sprint 1`) and exported Jira CSV (`Jira (2).csv`).

---

### Definition of Ready (DoR) — 7 Checklist Items
A user story is **Ready** for Sprint Planning only when all of the following are true:
1. **INVEST Compliant:** Story follows `"As a / I want / So that"` format and passes Independent, Negotiable, Valuable, Estimable, Small, and Testable checks.
2. **Acceptance Criteria Defined:** Clear **Given / When / Then** scenarios (including negative/edge cases) are written and reviewed by Product Owner and QA.
3. **Estimated by the Team:** Story has an agreed **Fibonacci Story Point** estimate via Planning Poker.
4. **Dependencies Identified:** Any external APIs (SMS gateway, Hospital Information System) or prerequisite stories are unblocked or scheduled.
5. **UX / Wireframes Attached:** Approved UI mockups, error messages, and screen states are linked in the Jira ticket (for UI stories).
6. **Sized for One Sprint:** Story is small enough (`<= 8 SP`) to be completed and tested within a single sprint.
7. **Non-Functional Requirements Noted:** Latency (e.g. `< 3s` confirmation), concurrency/locking, and HIPAA/patient data privacy rules are explicitly stated.

---

### Definition of Done (DoD) — 7 Checklist Items
A user story is **Done** only when all of the following are complete:
1. **Code Complete & Peer-Reviewed:** Feature code is implemented, follows coding standards, and has at least one approved pull request review.
2. **Unit & Integration Tests Passing:** Automated tests cover happy paths and negative scenarios (including `'slot already taken'` concurrency) with `>= 80%` coverage and zero failing builds.
3. **Acceptance Criteria Verified by QA:** Every Given / When / Then scenario is executed and passed in the staging environment on target iOS/Android builds.
4. **No Open Critical/High Bugs:** All Severity 1 and Severity 2 defects raised during story testing are resolved and re-verified.
5. **Security & Privacy Checked:** Patient PII and appointment endpoints enforce authentication, role-based authorization, and encrypted transport.
6. **Documentation & API Specs Updated:** Swagger/OpenAPI docs, release notes, and Jira ticket comments/links are updated.
7. **Product Owner Accepted:** Demonstrated to and accepted by the Product Owner against the Sprint Goal, with the Jira issue moved to **Done**.
