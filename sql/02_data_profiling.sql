
/* Counts the No of Rows in each table */
SELECT 'leads' AS table_name, COUNT(*) AS row_count FROM leads
UNION ALL
SELECT 'stage_history', COUNT(*) FROM stage_history;

/* table name - column name - datatype */
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_name IN ('leads', 'stage_history')
ORDER BY table_name, ordinal_position;

