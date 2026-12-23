/* 07_revenue.sql
   Revenue = total_booking_amount_inr (= flight_itinerary_amount_inr + land_itinerary_amount_inr).
   budget_total_inr is the client budget only. Use it for lost leads, not for revenue.
   Assumes the 4 bad-date leads are removed (20,996 leads). */

/* #1. F6: Margin by package type (margin = gross margin / booking amount)
   Expected: Prebuilt 30.1%, Customized 13.7% */
SELECT package_type,
       COUNT(*) AS booked_leads,
       SUM(total_booking_amount_inr) AS revenue_inr,
       SUM(gross_margin_inr) AS margin_inr,
       ROUND(100.0 * SUM(gross_margin_inr) / SUM(total_booking_amount_inr), 1) AS margin_pct
FROM leads
WHERE final_status = 'Booked'
GROUP BY package_type
ORDER BY margin_pct DESC;

/* #2. Revenue and margin by consultant and package type
   Replaces revenue_margin_by_consltt_id, which used budget_total_inr as revenue. */
SELECT consultant_id,
       package_type,
       COUNT(*) AS booked_leads,
       SUM(total_booking_amount_inr) AS revenue_inr,
       SUM(gross_margin_inr) AS margin_inr,
       ROUND(100.0 * SUM(gross_margin_inr) / SUM(total_booking_amount_inr), 1) AS margin_pct
FROM leads
WHERE final_status = 'Booked'
GROUP BY consultant_id, package_type
ORDER BY consultant_id, package_type;

/* #3. F11: Lost client budget by the last stage before the drop
   Expected: SQL 6,115 leads, 1,546,820,000 INR, 35.4% (total 4,372,165,000) */
WITH lost AS (
    SELECT last_stage_reached, budget_total_inr
    FROM leads
    WHERE final_status IN ('Lost', 'Cancelled', 'No Response')
)
SELECT last_stage_reached,
       COUNT(*) AS lost_leads,
       SUM(budget_total_inr) AS lost_budget_inr,
       ROUND(100.0 * SUM(budget_total_inr) / (SELECT SUM(budget_total_inr) FROM lost), 1) AS share_pct
FROM lost
GROUP BY last_stage_reached
ORDER BY lost_budget_inr DESC;

/* #4. Flight and land split of revenue by package type
   Expected: Customized 887 booked, flight 140,492,000, land 171,442,200, flight 45.0%, margin 13.7%
             Prebuilt 2,097 booked, flight 312,093,400, land 381,713,700, flight 45.0%, margin 30.1% */
SELECT package_type,
       COUNT(*) AS booked_leads,
       SUM(flight_itinerary_amount_inr) AS flight_inr,
       SUM(land_itinerary_amount_inr) AS land_inr,
       SUM(total_booking_amount_inr) AS revenue_inr,
       ROUND(100.0 * SUM(flight_itinerary_amount_inr) / SUM(total_booking_amount_inr), 1) AS flight_share_pct,
       ROUND(100.0 * SUM(gross_margin_inr) / SUM(total_booking_amount_inr), 1) AS margin_pct
FROM leads
WHERE final_status = 'Booked'
GROUP BY package_type;
