
/* Counts the No of Rows in each table */
SELECT 'leads' AS table_name, COUNT(*) AS row_count FROM leads
UNION ALL
SELECT 'stage_history', COUNT(*) FROM stage_history;

/* table name - column name - datatype */
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_name IN ('leads', 'stage_history')
ORDER BY table_name, ordinal_position;

/* counts the null values in each column */
SELECT
  COUNT(*) - COUNT(lead_id)          AS null_lead_id,
  COUNT(*) - COUNT(lead_date)        AS null_lead_date,
  COUNT(*) - COUNT(departure_date)   AS null_departure_date,
  COUNT(*) - COUNT(booking_date)     AS null_booking_date,
  COUNT(*) - COUNT(gross_margin_inr) AS null_gross_margin
FROM leads;

/* counts duplicate lead_ids */
SELECT lead_id, COUNT(*) AS copies
FROM leads
GROUP BY lead_id
HAVING COUNT(*) > 1;

SELECT MIN(lead_date), MAX(lead_date),
        min(booking_date), max(booking_date),
       MIN(departure_date), MAX(departure_date)
FROM leads;