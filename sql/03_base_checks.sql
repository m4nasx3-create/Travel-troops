/* To filter out if there are any wrongful entries, in the case (CTW is entered before CNW)*/
SELECT
    ctw.lead_id,
    ctw.entered_date AS ctw_date,
    cnw.entered_date AS cnw_date
FROM stage_history ctw
JOIN stage_history cnw
    ON ctw.lead_id = cnw.lead_id
WHERE ctw.stage = 'CTW'
  AND cnw.stage = 'CNW'
  AND ctw.entered_date < cnw.entered_date;

/* To check if SQL was entered before MQL. */
SELECT COUNT(DISTINCT s1.lead_id) AS skipped_mql_leads
FROM stage_history s1
WHERE s1.stage = 'SQL'
  AND NOT EXISTS (
      SELECT 1
      FROM stage_history s2
      WHERE s2.lead_id = s1.lead_id
        AND s2.stage = 'MQL'
  );

/*to check if there are any leads with booking date on or after departure date*/
SELECT
    lead_id,
    destination,
    final_status,
    lead_date,
    booking_date,
    departure_date,
    (booking_date - departure_date) AS days_after_departure
FROM leads
WHERE booking_date IS NOT NULL
  AND departure_date IS NOT NULL
  AND booking_date >= departure_date
ORDER BY days_after_departure DESC;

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