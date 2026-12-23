# 1. Future process: how it will work

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

**In one line:** the AI makes the first call and takes the requirements, so consultants start with leads that are ready.

## Today and future

| Topic | Today | Future |
|---|---|---|
| First contact | Every lead has an owner and a 15-minute timer, but the call can be missed when the consultant is busy making an itinerary; 22.6% of leads wait over 15 minutes | AI calls within 5 minutes; if there is no contact, the owner calls before minute 15, or any free consultant if the owner is busy |
| Taking requirements | Consultant, during discovery | AI asks six questions on the first call |
| Consultant's starting point | Every new lead | SQL leads with a summary, plus leads the AI did not reach |
| Follow-up | Calls and texts, tracked by hand | Spaced texts and consultant calls. No more AI calls |
| Idle leads | No automatic alert | Alert at 24 and 48 hours |
| Parked leads (Boomerang) | No fixed date or owner | Owner, reason and date within 35 days |
| CNW and CTW | Consultant's own judgement | Set entry facts |
| Loss reason | 51.3% are generic | One structured reason |

## Steps

| Step | Who | What happens | Status | Problem it solves | Requirement |
|---|---|---|---|---|---|
| 1 | Customer | Sends an enquiry by web or ad form, with a consent choice | Changed | Unqualified leads | FR-02 |
| 2 | AI / n8n | Checks fields, merges duplicates | New | Unqualified leads | FR-01 |
| 3 | AI / n8n | Checks consent, opt-out, calling hours | New | Late first call | FR-02 |
| 4 | AI / n8n | Assigns one consultant, starts the 15-minute clock (as today) | Existing | Already in place | No change |
| 5 | AI / n8n | Calls within 5 minutes, even if the consultant is busy (the only AI call) | New | Late first call | FR-03, FR-04 |
| 6 | AI / n8n | Says it is an AI, takes the requirements in minutes 5–10 | New | Unqualified leads, Custom quote rework | FR-04 |
| 7 | AI / n8n | Hands over on request, low confidence or complaint; records opt-out | New | Late first call | FR-02, FR-05 |
| 8 | AI / n8n | Flags mismatch or group over 12, scores the lead | New | Unqualified leads, Custom quote rework | FR-06 |
| 9 | AI / n8n | Requirements complete: moves to SQL, sends a summary | New | Late first call, Vague loss reasons | FR-07, FR-08 |
| 10 | Travel Consultant | No answer by minute 10: owner calls before minute 15, or any free consultant if the owner is busy; lead stays with its owner, at MQL | Changed | Late first call | FR-03 |
| 11 | Travel Consultant | Still no contact: spaced texts (automatic or manual) and own calls | Changed | Unqualified leads | FR-09 |
| 12 | Travel Consultant | Works SQL leads: confirms needs, quotes; custom ticket needs a full brief | Changed | Slow internal tickets, Custom quote rework | FR-14 |
| 13 | Supply Team | Sources custom rates; ticket times are saved | Changed | Slow internal tickets | FR-14 |
| 14 | AI / n8n | Sends stage-ageing alerts at 24 and 48 hours | New | Idle leads go unnoticed | FR-10 |
| 15 | Travel Consultant | Parks a lead only with owner, date and reason | Changed | Parked leads not followed up | FR-11 |
| 16 | Travel Consultant | Moves to CNW or CTW only when the entry rule is met | Changed | Unclear CNW and CTW rules | FR-12 |
| 17 | Finance & CX | Sends payment link, checks 30% instalment | Existing | Out of scope | No change |
| 18 | Travel Consultant | Closes as Booked, or with a structured loss reason | Changed | Vague loss reasons | FR-13 |
| 19 | Travel Consultant | Edits flight dates on the itinerary page (after pilot set-up) | New | Slow flight-date editing | FR-15 |

## What to expect
- AI calls: up to about 1,750 a month in full use, or about 1,750 in total for the pilot group (Assumption: all leads are eligible).
- If the AI also gets 59.1% unanswered (Assumption), more than half its calls will need the consultant before minute 15.
- AI-qualified leads skip basic MQL work, so before/after MQL numbers do not compare. Compare the pilot groups from SQL onwards.
- Replies in 0–5 minutes book at 15.6%, in 5–10 minutes at 16.2%. The gain to look for is fewer late contacts and more consultant time, not extra speed.
