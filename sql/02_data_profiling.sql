
/* Counts the No of Rows in each table */
SELECT 'leads' AS table_name, COUNT(*) AS row_count FROM leads
UNION ALL
SELECT 'stage_history', COUNT(*) FROM stage_history;

/* table name - column name - datatype */
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_name IN ('leads', 'stage_history')
ORDER BY table_name, ordinal_position;

/* to query revenue and margin by package type and consultant id*/
SELECT consultant_id,
        package_type,
       COUNT(*) AS booked,
       SUM(budget_total_inr) AS revenue,
       SUM(gross_margin_inr) AS margin,
       ROUND(100.0 * SUM(gross_margin_inr) / SUM(budget_total_inr), 1) AS margin_pct,
       ROUND(AVG(budget_total_inr), 0) AS avg_booking_value
FROM leads
WHERE final_status = 'Booked'
GROUP BY consultant_id,
        package_type
order by consultant_id,
case package_type when 'Prebuilt' then 1 when 'Customized' then 2 else 99 end;


SELECT last_stage_reached,
       COUNT(*) AS lost_leads,
       SUM(budget_total_inr) AS lost_budget,
       ROUND(AVG(budget_total_inr), 0) AS avg_value_per_lost_lead
FROM leads
WHERE final_status IN ('Lost', 'Cancelled')
GROUP BY last_stage_reached
ORDER BY case last_stage_reached 
    WHEN 'MQL' THEN 1 
    WHEN 'SQL' THEN 2 
    WHEN 'Good lead' then 3 
    when 'CNW' THEN 4 
    WHEN 'CTW' THEN 5 
    WHEN 'Boomerang' then 6 
    else 99 end;