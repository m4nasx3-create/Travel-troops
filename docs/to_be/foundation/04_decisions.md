# 4. Decisions and disagreements

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

This is a **simulated design review** written for this case study. It is not in the interview log, and no real person said these things. "Evidence" shows what the sources really contain.

| Topic | First proposal | Objection | Evidence | Decision | Still open |
|---|---|---|---|---|---|
| Who calls first | Sales Team Lead: consultant calls first, AI at minute 10, to keep the KPI with the consultant | Travel Consultants: basic calls take time from serious leads | Travel Consultants asked for "automated pre-call qualification"; 62.1% had no reply after 5 minutes | AI calls within 5 minutes; consultant starts from SQL (FR-03, FR-04, FR-07) | With 59.1% unanswered, consultants still make many first calls |
| Owner busy at minute 10 | Only the owner makes the backup call | The owner may still be busy making an itinerary | No data field for this. Reassigned leads book less (9.1% vs 14.9%), which is a link only | Any free consultant calls; the lead stays with its owner (FR-03) | What to do if no consultant is free |
| AI follow-up calls | CRM/IT: AI also makes follow-up calls, to save effort | Bali Team Manager: customers should then deal with their consultant | No interview covers this. Reassigned leads book less (9.1% vs 14.9%), which is a link only | One AI call, then texts and consultant calls (FR-04, FR-09) | Follow-up time: measure in weeks 1–2 |
| Follow-up period | CRM/IT: stop follow-up on day 7 | Sales Team Lead: some customers need longer | Median 15 days to close; TRAI uses 7 days | 7 days is normal; owner can extend with a reason and date (FR-09) | After day 7: needs legal review |
| Consent before parking | CRM/IT: record consent before parking in Boomerang | Bali Team Manager: an extra step not done today | No such step as-is; no consent field | No consent step; opt-out still stops contact (FR-02, FR-11) | Accepted risk: needs legal review before go-live |
| Flight-date editing | CRM/IT: leave out flight-date editing; it needs its own screen design | Travel Consultants: one of their three main tool problems | Both in the interview log; no data field | FR-15, "Could", separate track | No baseline: measure in weeks 1–2 |
