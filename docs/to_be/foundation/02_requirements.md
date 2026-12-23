# 2. Requirements: what the new process must do

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

The numbers behind the evidence are in [Measures](03_measures.md). The problems are described in the As-Is report.

**Priority:** Must = needed for the pilot. Should = important, can follow. Could = useful, if there is time.

## What it must do

| ID | Requirement | Problem it solves | Evidence | Asked by | Priority | Measured by |
|---|---|---|---|---|---|---|
| FR-01 | Check required fields and merge duplicates before any contact | Unqualified leads | 29.3% end as No Response | Sales Team Lead, CRM/IT | Must | M-02 Complete answers |
| FR-02 | AI call only with consent on the enquiry form, no opt-out, and 10:00–21:00; an opt-out stops all contact | Late first call | Late replies book less | CRM/IT, Customers | Must | M-08 Opt-outs and complaints |
| FR-03 | First call does not wait for a busy consultant: AI calls within 5 minutes; no real contact by minute 10, owner calls before minute 15, or any free consultant if the owner is busy; the lead stays with its owner | Late first call | Late replies book less; Reassigned leads book less | Sales Team Lead, Travel Consultants | Must | M-01 Late contact |
| FR-04 | First call only: AI says it is an AI, then asks destination, dates, travellers, budget, hotel stars, passport status | Unqualified leads, Late first call, Custom quote rework | 29.3% end as No Response; Late replies book less; Budget mismatch books less | Travel Consultants, Customers | Must | M-02 Complete answers |
| FR-05 | Hand the call to a person on request, low confidence or complaint | Late first call | Late replies book less | Travel Consultants, Customers | Must | M-08 Opt-outs and complaints |
| FR-06 | Flag star/budget mismatch or group over 12, then score High, Medium or Low with reasons | Unqualified leads, Custom quote rework | 29.3% end as No Response; Budget mismatch books less | Sales Team Lead, Travel Consultants | Should | M-02 Complete answers |
| FR-07 | After the AI call, update the CRM and send the owner a summary; all six answers recorded = straight to SQL | Late first call, Vague loss reasons | Late replies book less; Reassigned leads book less | Travel Consultants, CRM/IT | Must | M-02 Complete answers |
| FR-08 | Log each contact attempt: time, channel, human or AI, result; only two-way contact stops the clock | Late first call, Vague loss reasons | 29.3% end as No Response; Late replies book less | Sales Team Lead, Data and Training | Must | M-01 Late contact |
| FR-09 | After the AI call, text and consultant calls only: up to 5 spaced attempts, normally in 7 days; owner can extend with a reason and next date | Unqualified leads | 29.3% end as No Response | Sales Team Lead, Travel Consultants | Must | M-03 No Response |
| FR-10 | Alert the owner after 24 hours without activity in a stage, the Team Lead after 48 | Idle leads go unnoticed | SQL is the biggest leak; Dropped leads wait longer | Bali Team Manager, Sales Team Lead | Should | M-04 Idle leads |
| FR-11 | Park a lead only with an owner, reason and re-contact date within 35 days; remind the owner that day | Idle leads go unnoticed, Parked leads not followed up | SQL is the biggest leak; Parked leads book less; Parked leads cancel after a median 37 days; SQL loses the most client budget; Parked bookings take longer | Bali Team Manager, Travel Consultants | Must | M-05 Long parking |
| FR-12 | Set entry facts before a lead moves to CNW or CTW | Unclear CNW and CTW rules | Interviews only | Bali Team Manager, Sales Team Lead | Should | M-04 Idle leads |
| FR-13 | One structured loss reason and the last stage at close | Vague loss reasons | 29.3% end as No Response; SQL loses the most client budget | Marketing, Data and Training | Should | M-06 Vague loss reasons |
| FR-14 | Complete brief before a custom-quote ticket; save its open and close times | Slow internal tickets, Custom quote rework | Dropped leads wait longer; Prebuilt earns more margin | Travel Consultants, Supply Team | Could | M-04 Idle leads |
| FR-15 | Edit flight dates on the itinerary page, without going back to the main page | Slow flight-date editing | Interviews only | Travel Consultants, CRM/IT | Could | M-04 Idle leads |

Each of these has one user story with the same number (FR-01 has US-01). FR-14 measures ticket time; it does not promise faster tickets. FR-15 is a separate CRM/IT screen change, outside the AI flow.

## How well it must do it

| ID | Requirement | Problem it solves | Evidence | Asked by | Priority | Measured by |
|---|---|---|---|---|---|---|
| NFR-01 | Privacy: passport status only, never numbers or scans; no audio by default; access by role | Late first call | Interviews only | CRM/IT, Customers | Must | M-08 Opt-outs and complaints |
| NFR-02 | AI gives no quotes, discounts or payments | Late first call | Prebuilt earns more margin | Chief Revenue Officer, Finance | Must | M-07 Margin |
| NFR-03 | Legal sign-off, AI-call declaration and approved number before any live call | Late first call | Interviews only | Chief Revenue Officer, CRM/IT | Must | M-08 Opt-outs and complaints |
| NFR-04 | 3 system tries (not 3 customer calls), failure alert in 5 minutes, then a manual task for the owner | Late first call | Late replies book less | Travel Consultants, CRM/IT | Must | M-01 Late contact |
| NFR-05 | AI call starts within 5 minutes of arrival; CRM updated within 2 minutes of call end | Late first call | Late replies book less | Sales Team Lead, CRM/IT | Must | M-01 Late contact |
| NFR-06 | Time-stamped record of each automated step, no edits allowed | Vague loss reasons | Interviews only | CRM/IT, Data and Training | Should | M-01 Late contact |
| NFR-07 | No more than 3 new required fields per stage | Vague loss reasons | Interviews only | Travel Consultants, CRM/IT | Should | M-06 Vague loss reasons |

These have no user story. They are tested directly.

## Use case
**UC-01 "Qualify a new lead with the AI calling agent"** covers FR-01 to FR-09 and NFR-01 to NFR-06.

## Coverage
All nine problems in the As-Is report have at least one requirement. The finding "Consultants book at similar rates (12.0% to 15.4%)" has none: it supports fixing the process, not ranking people.
