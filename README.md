# Manufacturing Data Dashboard

By Arun Kumar Soora

## Overview
A manufacturing analytics dashboard that tracks production output, quality, downtime, and operational KPIs in one view, turning raw plant and production records into decision-ready reporting for operations teams.

## Tools
- Excel — data cleaning, validation, pivot analysis, and KPI calculations
- SQL — querying, joining, and aggregating production and quality data
- Power BI — interactive dashboards, DAX measures, and KPI visuals
- Python — data preparation, automation, and exploratory analysis (pandas)

## What the project does
- Consolidates production, quality, and downtime data into a clean analytical model
- Calculates KPIs such as output, defect/reject rate, yield, and downtime by line, shift, and period
- Visualizes trends and exceptions so bottlenecks and quality issues are easy to spot
- Supports drill-down from plant-level KPIs to line, product, and time-period detail

## Results
- A single, refreshable dashboard replacing manual, spreadsheet-only reporting
- Faster identification of production bottlenecks, downtime drivers, and quality trends
- Consistent KPI definitions across Excel, SQL, Power BI, and Python workflows

## Data & privacy
No private, proprietary, or personally identifiable data is included in this repository. Only project descriptions and methods are shared.

## Quantified results (resume)
- **3,669 total rejects** identified across the analyzed production period.
- **1,554 downtime minutes** quantified and attributed by machine and reason.
- **Stopper machine = top downtime contributor** — Pareto analysis pointed maintenance and process-improvement effort at the stopper first.

## Sample data & SQL (try it yourself)
- [`data/vial_filling_rejects_downtime.csv`](data/vial_filling_rejects_downtime.csv) — **SAMPLE / SYNTHETIC data only** (every row is labeled `SAMPLE_SYNTHETIC`). No private, company, or patient data is included; the full dataset behind the results above is not published.
- [`sql/queries.sql`](sql/queries.sql) — example SQL queries for vial filling rejects and downtime analysis.

## Power BI visualization

Dashboard design, KPI cards, charts, DAX measure examples, and a screenshot placeholder (sample data only): [powerbi/README.md](powerbi/README.md)

## Dashboard Preview (Sample Data)

![Manufacturing rejects and downtime dashboard - sample data](powerbi/screenshots/manufacturing-dashboard.svg)

*Power BI-style dashboard built from the sample data in `data/vial_filling_rejects_downtime.csv` (20 sample batches): 25,283 vials filled, 641 rejects (2.53% reject rate), and 1,451 minutes of downtime. Illustrative sample data only - not production data.*
