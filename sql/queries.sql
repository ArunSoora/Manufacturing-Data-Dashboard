-- Manufacturing Data Dashboard: SQL queries
-- Table: production_records (load data/sample_synthetic_data.csv to try these).
-- SAMPLE DATA ONLY: the CSV in this repo is synthetic and contains no private or company data.
-- Resume-scale findings these queries reproduce on the full (private, not included) dataset:
--   3,669 total rejects; 1,554 downtime minutes; stopper machine = top downtime contributor.

-- 1) Headline KPIs: production, rejects, reject rate, downtime
SELECT SUM(units_produced) AS units_produced,
       SUM(units_rejected) AS total_rejects,
       ROUND(100.0 * SUM(units_rejected) / NULLIF(SUM(units_produced),0), 2) AS reject_rate_pct,
       SUM(downtime_minutes) AS total_downtime_minutes
FROM production_records;

-- 2) Pareto of reject reasons
SELECT reject_reason, SUM(units_rejected) AS rejects,
       ROUND(100.0 * SUM(units_rejected) / SUM(SUM(units_rejected)) OVER (), 2) AS pct_of_rejects
FROM production_records GROUP BY reject_reason ORDER BY rejects DESC;

-- 3) Downtime by machine (identifies the stopper machine as top contributor)
SELECT machine, SUM(downtime_minutes) AS downtime_minutes, COUNT(*) AS events
FROM production_records GROUP BY machine ORDER BY downtime_minutes DESC;

-- 4) Downtime by reason
SELECT downtime_reason, SUM(downtime_minutes) AS downtime_minutes
FROM production_records GROUP BY downtime_reason ORDER BY downtime_minutes DESC;

-- 5) Reject rate by line and shift
SELECT line, shift, SUM(units_produced) AS produced, SUM(units_rejected) AS rejects,
       ROUND(100.0 * SUM(units_rejected) / NULLIF(SUM(units_produced),0), 2) AS reject_rate_pct
FROM production_records GROUP BY line, shift ORDER BY reject_rate_pct DESC;

-- 6) Daily trend for the dashboard
SELECT production_date, SUM(units_produced) AS produced,
       SUM(units_rejected) AS rejects, SUM(downtime_minutes) AS downtime_minutes
FROM production_records GROUP BY production_date ORDER BY production_date;
