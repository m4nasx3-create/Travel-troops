/* Displays consultant-wise performance. */
SELECT consultant_id,
       COUNT(*) AS leads,
       ROUND(100.0 * COUNT(*) FILTER (WHERE last_stage_reached = 'SQL'
             AND final_status <> 'Booked') / COUNT(*), 1) AS pct_stuck_sql,
       ROUND(100.0 * COUNT(*) FILTER (WHERE went_boomerang = 'TRUE') / COUNT(*), 1) AS pct_boomerang,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
WHERE consultant_id IS NOT NULL
GROUP BY consultant_id
ORDER BY booking_rate DESC;

/* Shows booking rate of Boomerang leads which reached sql */
SELECT went_boomerang,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate
FROM leads
WHERE lead_id IN (
  SELECT DISTINCT lead_id
  FROM stage_history
  WHERE stage = 'SQL'
)
GROUP BY went_boomerang;

/* Shows Booking rates of Package types */
SELECT package_type,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
GROUP BY package_type;

/* F8: Booking rate when the 15-minute first reply is missed
   Expected: TRUE 4,736 leads, 442 booked, 9.3% | FALSE 16,260 leads, 2,542 booked, 15.6% */
SELECT missed_15min_call,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate
FROM leads
GROUP BY missed_15min_call;

/* F9: Booking rate when hotel star wish does not fit the budget
   Expected: TRUE 1,737 leads, 59 booked, 3.4% | FALSE 19,259 leads, 2,925 booked, 15.2% */
SELECT star_budget_mismatch,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate
FROM leads
GROUP BY star_budget_mismatch;

/* F10: Booking rate when the lead moved to another consultant
   Expected: TRUE 2,361 leads, 215 booked, 9.1% | FALSE 18,635 leads, 2,769 booked, 14.9% */
SELECT lead_reassigned,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate
FROM leads
GROUP BY lead_reassigned;
