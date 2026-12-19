
/*count of leads in each stage(used distinct to avoid the boomerang o)*/
SELECT stage,
       COUNT(DISTINCT lead_id) AS leads_reached
FROM stage_history
GROUP BY stage
ORDER BY leads_reached DESC;

SELECT stage, COUNT(*) AS transitions
FROM stage_history
GROUP BY stage
ORDER BY transitions DESC;

/* Calculates Stage to Stage Conversion in % */
WITH reached AS (
  SELECT stage, COUNT(DISTINCT lead_id) AS leads
  FROM stage_history
  WHERE stage IN ('MQL','SQL','Good lead','CTW','Booked')
  GROUP BY stage
),
ordered AS (
  SELECT stage, leads,
         CASE stage WHEN 'MQL' THEN 1 WHEN 'SQL' THEN 2
                    WHEN 'Good lead' THEN 3 WHEN 'CTW' THEN 4
                    WHEN 'Booked' THEN 5 END AS step
  FROM reached
),
previous_stage AS (
  SELECT step + 1 AS next_step,
         leads    AS previous_leads
  FROM ordered
),
mql_total AS (
  SELECT leads AS mql FROM ordered WHERE step = 1
)
SELECT ordered.step,
       ordered.stage,
       ordered.leads,
       ROUND(100.0 * ordered.leads / previous_stage.previous_leads, 1) AS pct_of_previous,
       ROUND(100.0 * ordered.leads / mql_total.mql, 1)                 AS pct_of_mql
FROM ordered
LEFT JOIN previous_stage ON previous_stage.next_step = ordered.step
CROSS JOIN mql_total
ORDER BY ordered.step;

/* displays where each lead dropped and reason */
SELECT last_stage_reached, final_status, COUNT(*) AS leads
FROM leads
GROUP BY last_stage_reached, final_status
ORDER BY last_stage_reached, leads DESC;

/* Same Query as above but sorted in funnel order*/
SELECT last_stage_reached, final_status, COUNT(*) AS leads
FROM leads
GROUP BY last_stage_reached, final_status
ORDER BY
  CASE last_stage_reached
    WHEN 'None'THEN 0
    WHEN 'MQL'THEN 1
    WHEN 'SQL'THEN 2
    WHEN 'Good lead' THEN 3
    WHEN 'CNW'THEN 4
    WHEN 'CTW'THEN 5
    when 'Booked'then 6
    WHEN 'Boomerang'THEN 7
    ELSE 99
  END,
  leads DESC;

/* Overall Convert per Consumption rate of the whole team (OCC%) */
SELECT COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       COUNT(*) AS total,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked')
             / COUNT(*), 1) AS booking_rate_pct
FROM leads;

/* occ% of all travel consultants */
SELECT consultant_id,
       COUNT(*) FILTER (WHERE final_status = 'Booked') AS booked,
       COUNT(*) AS total,
       ROUND(100.0 * COUNT(*) FILTER (WHERE final_status = 'Booked')
             / COUNT(*), 1) AS booking_rate_pct
FROM leads
WHERE consultant_id IS NOT NULL
GROUP BY consultant_id
ORDER BY booking_rate_pct DESC;