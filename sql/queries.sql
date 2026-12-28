-- Manufacturing Data Dashboard: SQL queries
-- Table: vial_filling_records (load data/vial_filling_rejects_downtime.csv to try these).
-- SAMPLE DATA ONLY: the CSV in this repo is synthetic and contains no private or company data.
-- Resume-scale findings these queries reproduce on the full (private, not included) dataset:
--   3,669 total rejects; 1,554 downtime minutes; stopper machine = top downtime contributor.

-- 1) Headline KPIs: vials filled, rejects, reject rate, downtime
SELECT SUM(vials_filled) AS vials_filled,
       SUM(vials_rejected) AS total_rejects,
       ROUND(100.0 * SUM(vials_rejected) / NULLIF(SUM(vials_filled),0), 2) AS reject_rate_pct,
       SUM(filling_downtime_minutes) AS total_downtime_minutes
FROM vial_filling_records;

-- 2) Pareto of vial reject reasons
SELECT vial_reject_reason, SUM(vials_rejected) AS rejects,
       ROUND(100.0 * SUM(vials_rejected) / SUM(SUM(vials_rejected)) OVER (), 2) AS pct_of_rejects
FROM vial_filling_records GROUP BY vial_reject_reason ORDER BY rejects DESC;

-- 3) Downtime by filling machine (identifies the stopper machine as top contributor)
SELECT filling_machine, SUM(filling_downtime_minutes) AS downtime_minutes, COUNT(*) AS events
FROM vial_filling_records GROUP BY filling_machine ORDER BY downtime_minutes DESC;

-- 4) Downtime by reason
SELECT downtime_reason, SUM(filling_downtime_minutes) AS downtime_minutes
FROM vial_filling_records GROUP BY downtime_reason ORDER BY downtime_minutes DESC;

-- 5) Reject rate by filling line and shift
SELECT filling_line, shift, SUM(vials_filled) AS filled, SUM(vials_rejected) AS rejects,
       ROUND(100.0 * SUM(vials_rejected) / NULLIF(SUM(vials_filled),0), 2) AS reject_rate_pct
FROM vial_filling_records GROUP BY filling_line, shift ORDER BY reject_rate_pct DESC;

-- 6) Daily trend for the dashboard
SELECT filling_date, SUM(vials_filled) AS filled, SUM(vials_rejected) AS rejects, SUM(filling_downtime_minutes) AS downtime_minutes
FROM vial_filling_records GROUP BY filling_date ORDER BY filling_date;
