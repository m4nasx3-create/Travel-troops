/* filers lead count by destination */
select leads.destination,
count(lead_id) as lead_count
from leads
group by destination
order by lead_count DESC

/* to display number of leads in each stage historically*/
select stage, count (*) as transition
from stage_history
group by stage_history.stage
order by transition DESC

/* shows final lead stage of all 7000 leads*/
select final_status, count(*) as lead_count
from leads
group by final_status
order by lead_count DESC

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

SELECT consultant_id,
count (*) as No_of_Bookings,
sum(budget_total_inr) as NBV,
0.25*sum(budget_total_inr) AS GM
from leads
where final_status = 'Booked'

group by consultant_id
order by No_of_Bookings desc

DROP TABLE stage_history