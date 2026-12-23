/* #1. to find the average, median, maximum number of days in each stage */
SELECT stage,
       COUNT(*) AS entries,
       ROUND(AVG(days_in_stage), 1) AS avg_days,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_in_stage) AS median_days,
       MAX(days_in_stage) AS max_days
FROM stage_history
GROUP BY stage
ORDER BY CASE stage
  WHEN 'MQL' THEN 1 WHEN 'SQL' THEN 2 WHEN 'Boomerang' THEN 3
  WHEN 'Good lead' THEN 4 WHEN 'CNW' THEN 5 WHEN 'CTW' THEN 6
  ELSE 99 END;

/* #2. Shows the average number of days for each stage based on outcome of the stage */
SELECT stage, outcome,
       COUNT(*) AS entries,
       ROUND(AVG(days_in_stage), 1) AS avg_days
FROM stage_history
GROUP BY stage, outcome
ORDER BY case stage
WHEN 'MQL' THEN 1 WHEN 'SQL' THEN 2 WHEN 'Boomerang' THEN 3
  WHEN 'Good lead' THEN 4 WHEN 'CNW' THEN 5 WHEN 'CTW' THEN 6
  ELSE 99 END, outcome;

/* #3. No of median days a lead stays in boomerang with outcome */
SELECT outcome, next_stage,
       COUNT(*) AS leads,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_in_stage) AS median_days_parked
FROM stage_history
WHERE stage = 'Boomerang'
GROUP BY outcome, next_stage;

/* #4. Displays the number of days to convert for package types */
SELECT package_type,
       COUNT(*) AS booked,
       avg(days_to_close) as average_no_days,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
WHERE final_status = 'Booked'
GROUP BY package_type;

/* #5. F12: Median days to close, Boomerang vs not Boomerang (booked leads only)
   Expected: TRUE 1,136 booked, median 61 | FALSE 1,848 booked, median 11 */
SELECT went_boomerang,
       COUNT(*) AS booked_leads,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close) AS median_days_to_close
FROM leads
WHERE final_status = 'Booked'
GROUP BY went_boomerang;
