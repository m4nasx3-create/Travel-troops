# Introduction
✈️ Why do people ask for a holiday quote and then never book? This project follows the leads of an online travel company, **Travel Troops**, from the first call to the final booking. It looks at 🔍 where customers drop off, 🧩 why it happens, and 🤖 how a better process, with an AI first call, could help.

*The company and its data are simulated.*

🔍 SQL queries? Check them out here: [sql folder](sql/)

📄 Short on time? Read the [Recommendation and Portfolio Pack](docs/portfolio/09_Recommendation_and_Portfolio_Pack.pdf)

# Background
I have general experience in travel sales, and I kept coming back to one problem. Consultants put a lot of effort into a customer: they call, take the requirements and prepare an itinerary. Then the customer goes quiet, or books with someone else.

I wanted to find out where this happens and what a business analyst could do about it.

### The questions I wanted to answer were:

1. Where do we lose the most customers?
2. Does a late first call matter?
3. What else is linked to fewer bookings?
4. Why do consultants miss the first call?
5. What should the new process look like, and does the idea work?

### How a lead moves
The sales team uses short names for each stage. Here is what they mean:

| Stage | What it means |
| :--- | :--- |
| MQL | The customer has been contacted once |
| SQL | The consultant has taken the requirements |
| Good lead | The customer shows real interest in booking |
| CNW | "Convert Next Week": likely to book next week |
| CTW | "Confirmed This Week": will book and pay this week |
| Booked | The first instalment is paid |
| Boomerang | The lead is parked to be contacted later |

*Here, SQL is a sales stage (Sales Qualified Lead). It is not the query language.*

# Tools I Used

- **SQL and PostgreSQL:** To clean the data, follow each lead through the stages and compare booking rates.
- **Excel:** For the workbook that holds the requirements, measures and their links.
- **Dashboard:** To show the main findings on one page.
- **Looker Studio:** To build the KPI dashboard with targets and filters.
- **Process maps:** To draw how the work happens today and how it should happen.
- **n8n:** To build a working prototype of the new first-call process.
- **Bolna:** An AI voice agent, used to test the prototype on real calls to my own phone.
- **Visual Studio Code, Git & GitHub:** To write my queries and keep track of changes.

# The Analysis
I looked at one year of leads, about 21,000 in total. Around 14 out of every 100 ended in a booking.

![Dashboard with the main findings](docs/portfolio/assets/dashboard.png)
*My dashboard, showing the full year on one page. OCC% is the share of leads that book.*

### 1. Where do we lose the most customers?
I counted how many leads reached each stage, then compared each stage with the one before it.

```sql
SELECT stage,
       COUNT(DISTINCT lead_id) AS leads_reached
FROM stage_history
GROUP BY stage
ORDER BY leads_reached DESC;
```

![Bar chart of leads reaching each stage](docs/portfolio/assets/eda_funnel.png)
*Bar chart showing how many leads reach each stage.*

- **The biggest loss comes after the requirements are taken.** Almost half of the leads stop there.
- **This is an expensive place to lose someone,** because the consultant has already spent time on the call and the requirements.

### 2. Does a late first call matter?
Every new lead already has an owner and a 15-minute timer for the first call. I compared the leads that got their call on time with the ones that did not.

```sql
SELECT missed_15min_call,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate
FROM leads
GROUP BY missed_15min_call;
```

| First call | Leads | Booking rate |
| :--- | ---: | ---: |
| Within 15 minutes | 16,260 | 15.6% |
| After 15 minutes | 4,736 | 9.3% |

![Bar chart of booking rate by first reply time](docs/portfolio/assets/eda_response.png)
*Bar chart showing the booking rate by how fast the customer got a first reply.*

- **Late calls go with fewer bookings.** This was true for all 12 consultants.
- **Being super fast does not add much.** A call in 5 minutes and a call in 10 minutes book at about the same rate. What matters is not being late.

### 3. What else is linked to fewer bookings?

- **Budget does not match the hotel.** When a customer wants a hotel their budget cannot cover, very few book: about 3 in 100, compared with 15 in 100 when it fits.
- **Parked leads.** Leads that are parked for later book less often than leads that keep moving. More than half stay parked for over 35 days.
- **Changing the consultant.** Leads passed to another consultant book less often.
- **Unclear loss reasons.** About half of the lost leads have a vague reason, so the team cannot learn much from them.

*These are links, not proof. For example, a late call may not be the only reason why a customer did not book.*

### 4. Why do consultants miss the first call?
The timer is not the problem, and neither is ownership. Both already exist.

The likely reason is simple: **the consultant is busy making an itinerary for another customer** when the new lead arrives. The clock keeps running, and nobody else steps in.

I used a fishbone diagram to go through the possible causes.

![Fishbone diagram of the causes](docs/portfolio/assets/fishbone.png)
*Fishbone diagram showing the possible causes behind lost leads.*

# The Solution
My idea is to let an AI make only the first call, so that consultants can spend their time on customers who are ready to talk.

1. A new enquiry comes in, and it gets an owner and a 15-minute timer, just like today.
2. The AI calls within 5 minutes and asks six simple questions about the trip.
3. If the customer answers, the consultant gets a ready summary.
4. If there is no answer by minute 10, the owner calls. **If the owner is busy, any free consultant calls.**
5. If the customer asks for a person, they get one. If they do not want calls, all contact stops.

The new process also adds alerts for leads that sit idle, a return date for parked leads, and one clear reason when a lead is lost.

![Map of the new first-call process](docs/portfolio/assets/to_be_swimlane_1.png)
*Process map of the new first call. Blue steps are new, yellow steps are changed and white steps stay the same.*

# The Prototype
I built the first-call process in n8n to check if the logic works.

![n8n workflow of the first-call process](docs/portfolio/assets/n8n_workflow.png)
*The workflow in n8n: check the lead, make the call, decide what happens next and save the result.*

- **Test with mock calls:** I sent 17 test leads through it, and all 17 gave the expected result.
- **Test with a real AI voice agent:** I made four calls to my own phone: one where I answered everything, one I did not pick up, one where I asked for a person and one where I opted out. Each one ended up in the right place after I fixed two mistakes that the mock tests had missed.

# My Recommendation
**Start with a 60-day pilot, not a full launch.** Half of the new leads would get the AI first call, and the other half would follow today's process. Then we compare them.

The pilot passes if clearly fewer customers are left waiting for their first contact, without hurting profit or annoying customers. It should only start after a legal check on AI calls.

# How I Would Measure Success
The project has 8 KPIs. These are the 5 that matter most for the pilot:

| KPI | Today | Target |
| :--- | ---: | :--- |
| **New leads with no real contact in 15 minutes (main KPI)** | 22.6%* | At least 5 points lower than today's process |
| Leads sitting idle in a stage for more than 2 days | 40.9% | 30% or less |
| Parked leads still waiting after 35 days | 57.4% | 30% or less |
| Profit margin (safety limit) | 25.0% | Not below 24% |
| Customers who opt out or complain (safety limit) | Not measured yet | 3% or less |

*\*This is the late first reply rate, the closest figure in the data. The targets are my proposals, because the pilot has not run.*

The two safety limits are there so that faster calls do not come at the cost of profit or unhappy customers. All 8 KPIs are in the [Pilot Plan](docs/portfolio/06_Agile_Delivery_and_Pilot_Plan.pdf).

### KPI Dashboard
I also built a dashboard in Google Looker Studio, so the team can follow these numbers in one place. It can be filtered by destination, package type, quarter and consultant.

![KPI dashboard built in Looker Studio](docs/portfolio/assets/kpi_dashboard.png)
*My KPI dashboard. On the gauges, the black line is the target. Orange means the target is missed and blue means it is met.*

- **The process KPIs all miss their targets today.** This is the starting point that the pilot should improve.
- **Profit margin is just above its safety limit,** so the pilot has to watch it closely.

The simulated data behind it is in [kpi_dashboard_data.csv](data/kpi_dashboard_data.csv).

# Project Documents

| # | Document | What you will find |
| :--- | :--- | :--- |
| 1 | [Business Requirements Document](docs/portfolio/01_Business_Requirements_Document.pdf) | The problem, the scope and what the new process must do |
| 2 | [BA Workbook](docs/portfolio/02_BA_Workbook.xlsx) | Requirements and how they link to the problems and tests |
| 3 | [EDA and Dashboard Insight Report](docs/portfolio/03_EDA_and_Dashboard_Insight_Report.pdf) | The full data analysis |
| 4 | [Process Model Report](docs/portfolio/04_Process_Model_Report_As_Is_and_To_Be.pdf) | Today's process, the new process and the gaps between them |
| 5 | [User Stories and Use Case](docs/portfolio/05_User_Stories_and_Use_Case.pdf) | What each user needs, and how we check it |
| 6 | [Agile Delivery and Pilot Plan](docs/portfolio/06_Agile_Delivery_and_Pilot_Plan.pdf) | How the work would be delivered and tested |
| 7 | [Risk Register and Mitigation Plan](docs/portfolio/07_Risk_Register_and_Mitigation_Plan.pdf) ([Excel](docs/portfolio/07_Risk_Register.xlsx)) | What could go wrong and what to do about it |
| 8 | [Prototype Test Report](docs/portfolio/08_Prototype_Test_Report.pdf) | Every test and its result |
| 9 | [Recommendation and Portfolio Pack](docs/portfolio/09_Recommendation_and_Portfolio_Pack.pdf) | The final recommendation on a few pages |

The prototype files are in the [prototype folder](docs/portfolio/prototype/).

# What I Learned

- **🧩 Look for the real cause:** At first it looked like the leads needed a timer and an owner. They already had both. The real gap was a busy consultant with no backup.
- **📊 Choose a measure you can prove:** I wanted to use bookings to judge the pilot, but 60 days is too short to show a clear change. So I chose late first contact instead.
- **🧹 Check the data first:** Four leads had a booking date on or after the travel date. I removed them before the analysis.
- **📞 Test with real calls:** The mock tests all passed, but real calls still showed two mistakes.

# Conclusion
### Insights
1. **Biggest loss:** Most customers leave after sharing their requirements, not at the first call.
2. **Late calls:** Customers who wait more than 15 minutes book less often.
3. **Real cause:** Consultants are likely busy with itineraries, and there is no backup.
4. **Best next step:** Test an AI first call, with a free consultant as backup, in a small pilot.

### Closing Thought
This project helped me practise the full work of a business analyst: asking the right questions, finding answers in the data, designing a better process and testing it. It also reminded me that a good solution does not replace people. It gives them more time for the customers who need them.

*I used AI tools to help write the documents and build the prototype. I reviewed and approved the final work.*
