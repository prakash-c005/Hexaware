# Set 2: Insurance Claims Portal

## Task 1: Product Vision and Approach

**Vision:** For insurance customers who need a simple way to claim and follow their settlement, the Insurance Claims Portal is a self-service web application that lets them lodge claims, upload documents and track status at any time. Unlike branch visits, phone calls and paper forms, it gives one clear view of every claim and reduces delays.

|Aspect|Waterfall|Agile (Scrum)|
|-|-|-|
|Delivery|One release at the end|Working increments every sprint|
|Requirements|Fixed early|Refined through the backlog|
|Feedback|Mostly late, at testing|At every Sprint Review|
|Cost of change|High|Lower|
|Risk|Problems surface late|Problems surface early|

**Why Agile suits this programme:** Claim rules, document types and regulations can change during development, so the backlog must be able to change too. Features can be released in steps, starting with Claim Registration. Early feedback from customers and claims officers helps fix confusing screens. Regulatory and security checks can be part of the Definition of Done.

## Task 2: Epics and User Stories

|ID|Epic|User story|
|-|-|-|
|US01|Claim Registration|As a customer, I want to select my policy, so that the claim is linked to the correct cover.|
|US02|Claim Registration|As a customer, I want to enter incident details, so that the insurer can assess my claim.|
|US03|Claim Registration|As a customer, I want to submit my claim and get a reference number, so that I have proof of lodging it.|
|US04|Claim Registration|As a customer, I want to save a draft claim, so that I can finish it later.|
|US05|Document Upload|As a customer, I want to upload documents for my claim, so that it can be verified.|
|US06|Document Upload|As a customer, I want to see which documents are required, so that I don't miss any.|
|US07|Document Upload|As a customer, I want to replace a rejected document, so that my claim can continue.|
|US08|Claim Tracking|As a customer, I want to view my claim status, so that I know its progress.|
|US09|Claim Tracking|As a customer, I want to see the claim history, so that I know what happened and when.|
|US10|Claim Tracking|As a customer, I want to see all my claims in one list, so that I can open any of them quickly.|
|US11|Settlement Notifications|As a customer, I want an email when my claim is approved or rejected, so that I learn the decision quickly.|
|US12|Settlement Notifications|As a customer, I want to see the settlement amount and its breakdown, so that I understand the payment.|
|US13|Settlement Notifications|As a customer, I want an SMS when payment is released, so that I can check my bank account.|

US05 is split into US05 and US14 in Task 3, giving a final backlog of 14 stories.

## Task 3: INVEST Review and Story Splitting

|Stories|Result|Observation|
|-|-|-|
|US01-US04, US06, US08-US12|Pass|Small, valuable and testable; can be built with sample records.|
|US07, US13|Pass with a note|Rejection and payment statuses can be simulated with test data.|
|US05 (original)|Fails Small|Covers several file types and ways of uploading; hard to estimate.|

**Vertical split of US05**

|ID|New story|
|-|-|
|US05|As a customer, I want to upload a PDF document to my claim, so that my written proof can be verified.|
|US14|As a customer, I want to upload photos of the damage to my claim, so that the loss can be assessed.|

Each new story includes the screen, processing and storage for one complete action, so it can be demonstrated on its own.

## Task 4: Acceptance Criteria (Claim Registration)

**US01: Select policy**

* **Given** a logged-in customer has an active policy
* **When** they start a new claim and select that policy
* **Then** the claim is linked to it and the incident details screen opens

**US02: Valid details**

* **Given** the customer has selected a policy
* **When** they enter the incident date, location and description and click Next
* **Then** the details are saved and the next step opens

**US02: Validation failure**

* **Given** the customer is on the incident details screen
* **When** they enter a future incident date and click Next
* **Then** the system shows "Incident date cannot be in the future" and does not continue

**US03: Submit claim**

* **Given** all mandatory details are complete
* **When** the customer clicks Submit
* **Then** the claim is registered, a unique reference number is shown and the status is "Submitted"

**US04: Save draft**

* **Given** the customer has partly filled in a claim
* **When** they click Save Draft
* **Then** the entries are saved and can be reopened and edited later

## Task 5: Estimated Backlog (Planning Poker, simulated session)

Reference story: US01 = 2 points, because it is small, clear and low in uncertainty.

|ID|Story|Points|
|-|-|-|
|US01|Select policy|2|
|US02|Enter incident details|5|
|US03|Submit claim and get reference|3|
|US04|Save draft claim|3|
|US05|Upload PDF document|5|
|US06|View required documents|2|
|US07|Replace rejected document|3|
|US14|Upload damage photos|5|
|US08|View claim status|2|
|US09|View claim history|3|
|US10|View all claims|2|
|US11|Email claim decision|3|
|US12|View settlement breakdown|5|
|US13|SMS on payment release|5|
|**Total**|**14 stories**|**48**|

**Outlier discussion (US13):** First-round votes included 3, 5 and 13. The high vote cited dependence on an SMS provider and the payment system; the low vote compared it with the email story. A test payment status can be used, but SMS setup and failures add effort. The second round settled on 5.

## Note: Roles, Events and Artifacts

**Roles**

* **Product Owner:** owns the backlog and sets priority.
* **Scrum Master:** coaches the team and removes blockers.
* **Developers:** build, test and estimate the work.

**Events**

* **Sprint:** a fixed period of one month or less that contains the other events.
* **Sprint Planning:** selects the Sprint Goal and the work.
* **Daily Scrum:** 15-minute check on progress towards the goal.
* **Sprint Review:** shows the increment and gathers feedback.
* **Sprint Retrospective:** agrees improvements to the way of working.

**Artifacts**

* **Product Backlog:** ordered list of work, with the Product Goal.
* **Sprint Backlog:** Sprint Goal, selected items and the plan.
* **Increment:** usable output that meets the Definition of Done.

  codex resume 01a2821c-f0b6-72f1-ae26-5c7e0dab5864

