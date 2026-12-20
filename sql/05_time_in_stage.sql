/* to find the average, median, maximum number of days in each stage */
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

/* Shows the average number of days for each stage based on outcome of the stage */
SELECT stage, outcome,
       COUNT(*) AS entries,
       ROUND(AVG(days_in_stage), 1) AS avg_days
FROM stage_history
GROUP BY stage, outcome
ORDER BY case stage
WHEN 'MQL' THEN 1 WHEN 'SQL' THEN 2 WHEN 'Boomerang' THEN 3
  WHEN 'Good lead' THEN 4 WHEN 'CNW' THEN 5 WHEN 'CTW' THEN 6
  ELSE 99 END, outcome;

