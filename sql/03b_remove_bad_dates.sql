/* Removes the leads found in 03_base_checks.sql with a booking date on or after the departure date.
   Run once, after 03 and before 04 to 07.
   Expected: 4 leads removed, 20,996 leads left. */
BEGIN;

/* stage history first, while the bad leads can still be looked up */
DELETE FROM stage_history
WHERE lead_id IN (
    SELECT lead_id
    FROM leads
    WHERE booking_date >= departure_date
);

DELETE FROM leads
WHERE booking_date >= departure_date;

COMMIT;

/* Expected: 20996 leads, 0 bad dates, 0 stage rows without a lead */
SELECT
    (SELECT COUNT(*) FROM leads) AS leads_left,
    (SELECT COUNT(*) FROM leads WHERE booking_date >= departure_date) AS bad_dates_left,
    (SELECT COUNT(*)
     FROM stage_history s
     WHERE NOT EXISTS (SELECT 1 FROM leads l WHERE l.lead_id = s.lead_id)) AS orphan_stage_rows;
