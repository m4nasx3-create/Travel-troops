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

/* Shows booking rate of Boomerang leads */
SELECT went_boomerang,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
GROUP BY went_boomerang;

/* Shows Booking rates of Package types */
SELECT package_type,
       COUNT(*) AS leads,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked') / COUNT(*), 1) AS booking_rate,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
GROUP BY package_type;