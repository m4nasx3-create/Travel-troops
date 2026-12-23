# 3. Measures: how we will know it works

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

**Baseline** = from the data. **Target** = proposed.

| ID | Measure | Baseline | Target | Owner |
|---|---|---|---|---|
| M-01 **Primary** | % of new leads with no real contact in 15 minutes | 22.6% (proxy: late first reply) | At least 5 points below the current-process group | Sales Team Lead |
| M-02 | % of qualified leads with all six answers | No baseline: measure in pilot weeks 1–2 | 80% or more | Travel Consultants |
| M-03 | % of leads closed as No Response | 29.3% | 26% or less (directional) | Sales Team Lead |
| M-04 | % of SQL, Good lead, CNW, CTW stage entries over 2 days | 40.9% | 30% or less | Bali Team Manager |
| M-05 | % of parked leads still parked after 35 days | 57.4% | 30% or less | Bali Team Manager |
| M-06 | % of unbooked exits with only a generic reason | 51.3% | 20% or less | Data and Training |
| M-07 Guardrail | Gross margin % of booking amount | 25.0% | Not below 24.0% | Chief Revenue Officer |
| M-08 Guardrail | % of contacted leads who opt out or complain (each also shown alone) | No baseline: measure in pilot weeks 1–2 | 3% or less; pause at 5% | CRM/IT |

- **Real contact** = a two-way exchange. Automatic messages, voicemail and unanswered AI calls do not count. M-01 always shows human, AI and neither.
- Leads arriving outside 10:00–21:00: the clock starts at the next 10:00 in both groups, and they are also shown separately.
- Booking rate and SQL to Booked are directional only, so they have no metric ID.
- **Assumptions behind the limits:** 24/48-hour alerts come from the Team Lead interview; 35 days comes from the data (parked leads cancel after a median 37 days). All targets, the 5-minute call, minute-10 handover, 7-day period, 5-point goal, 3%/5% guardrails and NFR limits are proposals.

## Why booking rate is not the pass/fail test
- 60 days gives about 3,450 to 3,500 leads, or 1,725 to 1,750 per group. At 95% confidence and 80% power, that detects a booking-rate change of about 3.3 points (3.5 with a stricter formula).
- Closing the whole late-reply gap adds at most about 298 bookings a year (1.4 points) and needs about 9,900 leads per group to see. **So booking rate cannot be the pass/fail test.**
- M-01 can detect about 4 points, so its target is 5.

## Baseline numbers

| Measure | Baseline | Count |
|---|---|---|
| Booked | 14.2% | 2,984 of 20,996 |
| Funnel | SQL to Booked 18.6% | MQL 20,323 > SQL 16,022 > Good lead 8,214 > CTW 4,129 > Booked 2,984 |
| No reply after 5 / 10 / 15 minutes | 62.1% / 36.3% / 22.6% | 13,031 / 7,627 / 4,736 |
| Booked, late vs on-time reply | 9.3% vs 15.6% | 442 of 4,736; 2,542 of 16,260 |
| MQL calls not answered | 59.1% | 42,355 of 71,616 |
| No Response | 29.3% | 6,157 of 20,996 |
| Booked, star/budget mismatch vs fit | 3.4% vs 15.2% | 59 of 1,737; 2,925 of 19,259 |
| Booked, reassigned vs not | 9.1% vs 14.9% | 215 of 2,361; 2,769 of 18,635 |
| Boomerang | Median 46 days parked | 7,097 parked; 5,904 return, 1,193 drop |
| Booked, Boomerang vs not (reached SQL) | 16.0% vs 20.7% | 1,136 of 7,097; 1,848 of 8,925 |
| Parked over 35 days | 57.4% | 4,072 of 7,097 |
| Stage entries over 2 days (SQL, Good lead, CNW, CTW) | 40.9% | 13,975 of 34,132 |
| Exits with a generic reason | 51.3% | 9,241 of 18,012 |
| Gross margin | 25.0% | Prebuilt 30.1%, Customized 13.7% |
| Lost client budget at SQL | 35.4% | ₹1.55 bn of ₹4.37 bn |
| Days in MQL, dropped vs moved on | 6.9 vs 2.6 (average) | Dropped leads wait longer at every active stage |
| Days parked before a parked lead cancels | Median 37 | 669 leads |
| Days to close, Boomerang vs not | Median 61 vs 11 | 1,136 and 1,848 booked leads |
| Good lead straight to CTW | 3,855 leads | Only 363 ever enter CNW |
| Leads that drop at SQL | 6,115 | The biggest leak by count |
| Consultants' booking rates | 12.0% to 15.4% | 12 consultants |

Sources: `leads.csv`, except stage, funnel and Boomerang counts, which use `stage_history.csv`.
**No baseline, measure in pilot weeks 1–2:** ticket turnaround, flight-date editing, questionnaire completeness, lead source.
**Also not in the data:** lead arrival time (dates only), consent, phone number.
