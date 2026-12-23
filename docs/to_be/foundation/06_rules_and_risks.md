# 6. Indian calling and data rules

*Simulated project: all data and interviews are simulated. Findings are links, not proven causes. Nothing has been built, piloted or put live.*

**All points need legal review.** Checked on official sources on 23 Dec 2026.

| Topic | Rule | Design effect |
|---|---|---|
| Automated calls | Software-dialled calls, including artificial voice, must be declared to the telecom provider first, or they count as unsolicited. [TRAI, 18 Sep 2026](https://www.trai.gov.in/sites/default/files/2026-09/Regulation_18092026.pdf) | NFR-03 is a go-live check. The mock build makes no real calls. |
| 7-day period | A written or digital enquiry, kept in checkable form, supports contact for 7 days (same source). | Normal period, not a hard stop (FR-09). Later contact is a listed risk; 97.7% of parked leads stay over 7 days. |
| Number series | 140 for promotional automated calls, 1600 for service or transactional. [TRAI, Feb 2025](https://www.trai.gov.in/sites/default/files/2025-02/Regulation_12022025.pdf) | Legal review decides our call type. |
| Calling hours | Before 10:00 and after 21:00 are off by default. [TRAI, May 2026](https://www.trai.gov.in/sites/default/files/2026-05/CA_21052026.pdf) | Calls 10:00–21:00 only (FR-02). |
| Personal data | Notice, consent and security rules (3, 5–16) start about mid-May 2027. [DPDP Rules 2025](https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf) | Design to them now (NFR-01). |
| Call recording | I found no official rule specific to business call recording. A voice is likely personal data. | Audio off; keep a text summary. |

Not confirmed: the Third Amendment's exact Gazette date. Its parts start 30, 60 and 90 days after it.
