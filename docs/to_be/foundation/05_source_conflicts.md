# 5. Where the sources disagree

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

For checking the numbers. Most readers can skip this document. "Used here" is my proposal.

| # | What disagrees | Used here |
|---|---|---|
| 1 | 22.6% is a late first **reply**, not "no real contact". 910 on-time leads never answered an MQL call; late or never answered = 5,646 (26.9%). | 22.6% as a proxy. Measure the true figure in weeks 1–2; same definition in both groups. |
| 2 | The As-Is report says itinerary work and Supply follow-ups cause missed calls. The dashboard says "to be confirmed". The interviews say these fill the day, not that they cause missed calls. No data field. | Itinerary work: confirmed by the Business Analyst on 23 Dec 2026 as the reason calls are missed; the data cannot measure it. Supply follow-ups: Assumption. |
| 3 | The As-Is report says dropped leads wait longer "at every stage". Not at Boomerang: 52.5 days dropped, 57.3 returned. | "Every active stage". |
| 4 | The As-Is report says loss reasons are generic. The Brief wants to measure completeness, which is already 100% of 18,012, but 51.3% are generic ("No reply to last 5 texts/calls", "Chose another company - other"). | Measure how specific the reason is. |
| 5 | The findings sheet suggests a follow-up cadence. All 3,666 No Response leads at MQL already had 5 or more unanswered calls; call times are not recorded. | Change spacing and channel, not the number of calls. |
| 6 | The Bali Team Manager sees the biggest drop at Good lead to CNW. Data: SQL loses 6,115, Good lead 3,996; only 363 enter CNW. | SQL is the biggest leak. |
| 7 | The Brief lists CTW before CNW; the As-Is report the reverse. 274 leads go CNW to CTW, none the other way. | CNW, then CTW. |
| 8 | Groups over 12: "automatic" (Brief), manual after contact (As-Is), after discovery (map). All 673 have only a NOTG row, so they leave at intake; none booked. | Flag at intake, consultant confirms. |
| 9 | The map returns Boomerang only to SQL. Data: 3,473 to SQL, 2,431 to MQL. | Both routes. |
| 10 | Map: "Called 5 times: Yes" goes to SQL, "No" to No Response. The text says the opposite. | The text; the new map asks "Contact made?". |
| 11 | `sql/03_base_checks.sql` uses `>` and finds 3 bad dates; `>=` finds 4 (L04844 is equal). | `>=`, 20,996 leads. |
| 12 | Excel `revenue_margin_by_conslt_id` divides margin by client budget (about 35% and 16%). | Booking amount: 30.1% and 13.7%. |
| 13 | Dashboard "Rev. Lost after Late Calls ₹10.06" crore = about 298 bookings × ₹337,045, as if late replies cause the whole gap. | A ceiling, not a loss or forecast. |
| 14 | Dashboard: 4,149 late lost leads. With 145 NOTG leads it is 4,294. | Say which one is used. |
| 15 | The Brief assumes Prebuilt closes faster. Both have a median of 15 days. | Not supported. |
| 16 | "Bali project, 3 consultants". Data: Bali is 14,552 leads (69%), 3 destinations, 12 consultants. | All destinations, 12 consultants; the 3 are interviewees. |
| 17 | Some text says late replies "cut" bookings or a mismatch "kills the deal". | "Is linked to". |
| 18 | The findings sheet suggests an auto-acknowledge; an automatic message is not first contact. | May be sent; never stops the clock. |
| 19 | The first brief gave the consultant 15 minutes, with AI at minute 10. | Changed: the AI calls first (see Decisions). |
| 20 | Customers and Data and Training are in the register but were not interviewed. | Cite as "register only". |
