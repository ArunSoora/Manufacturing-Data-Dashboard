# Power BI Visualization — Manufacturing Data Dashboard

> Sample/synthetic data only. No private, employer, or production-system data. Field names below are examples — rename them to match the CSV in `../data/` when you build the report.

## Purpose

Show production volume, quality, downtime, and delivery risk in one page so a plant or operations manager can see what changed, where, and whether it needs action.

## Data model (sample data)

| Table | Grain | Example fields |
|---|---|---|
| `FactProduction` | one row per shift / line / day | `production_date`, `plant`, `line`, `shift`, `product`, `units_produced`, `units_rejected`, `downtime_minutes`, `planned_minutes`, `orders_due`, `orders_on_time` |
| `DimDate` | one row per date | `date`, `month`, `quarter`, `year`, `week` |
| `DimLine` | one row per line | `line`, `plant`, `line_type` |

Steps: Get Data → Text/CSV from `data/` → Power Query (set types, trim text, replace errors) → relate `FactProduction[production_date]` to `DimDate[date]` (many-to-one, single direction) → mark `DimDate` as the date table.

## Dashboard design

Canvas 16:9 (1280 × 720). Title bar at top, slicers in a left rail, KPI cards in the top row, detail visuals below. One accent color for actuals, grey for targets/context, red only for breached thresholds. All visuals cross-filter; slicers: Date range, Plant, Line, Shift, Product.

```text
+------------------------------------------------------------------+
| Title: Manufacturing Operations        [Date] [Plant] [Line]     |
+----------+----------+----------+----------+----------+-----------+
| Units    | Reject % | Downtime | OEE proxy| On-time %|  Slicers  |
| Produced |          |  (hrs)   |          |          |  Shift    |
+----------+----------+----------+----------+----------+  Product  |
| Units produced vs target (line, by week)     | Reject % by line  |
|                                              | (bar, sorted)     |
+----------------------------------------------+-------------------+
| Downtime by reason / line (stacked bar)      | Units by product  |
|                                              | (treemap / bar)   |
+----------------------------------------------+-------------------+
| Detail table: date, plant, line, shift, units, reject %, downtime|
+------------------------------------------------------------------+
```

Pages: **1) Operations overview** (layout above), **2) Quality** (reject % trend, Pareto of defect/reason if available, line × shift heatmap via matrix conditional formatting), **3) Downtime & delivery** (downtime trend, on-time %, orders at risk table). Add drill-through from a line to a Line detail page, and tooltips showing the KPI definition.

## KPI cards

| Card | Measure | Format | Conditional formatting |
|---|---|---|---|
| Units Produced | `[Total Units]` | #,##0 | — |
| Reject Rate | `[Reject Rate %]` | 0.0% | red if > 3% (example target) |
| Downtime | `[Downtime Hours]` | 0.0 h | red if above prior period |
| Availability (OEE proxy) | `[Availability %]` | 0.0% | amber 85–90%, green ≥ 90% |
| On-Time Delivery | `[On-Time %]` | 0.0% | red if < 95% (example target) |

Each card: callout value + category label, small trend sparkline or vs-prior-period delta underneath, no border clutter.

## Charts

- **Line chart** — Units produced by week vs target line (constant/target measure), legend off, data labels only on last point.
- **Sorted bar chart** — Reject rate % by line (and by product on Quality page); highlight bars above target.
- **Stacked bar / column** — Downtime minutes by line, stacked by shift or downtime reason.
- **Matrix with conditional formatting** — Reject % by line (rows) × shift (columns) as a heatmap.
- **Treemap or bar** — Units by product family for mix.
- **Table** — Shift-level detail with reject % and downtime, sorted by reject % descending; enable drill-through.

Accessibility: title every visual with the question it answers, label axes with units, do not encode meaning by color alone, keep fonts ≥ 10 pt, check contrast.

## DAX measures (examples)

```dax
Total Units = SUM ( FactProduction[units_produced] )

Rejected Units = SUM ( FactProduction[units_rejected] )

Reject Rate % =
DIVIDE ( [Rejected Units], [Total Units] )

Downtime Hours =
DIVIDE ( SUM ( FactProduction[downtime_minutes] ), 60 )

Availability % =
DIVIDE (
    SUM ( FactProduction[planned_minutes] )
        - SUM ( FactProduction[downtime_minutes] ),
    SUM ( FactProduction[planned_minutes] )
)

On-Time % =
DIVIDE (
    SUM ( FactProduction[orders_on_time] ),
    SUM ( FactProduction[orders_due] )
)

Units vs Prior Week % =
VAR CurrentUnits = [Total Units]
VAR PriorUnits =
    CALCULATE (
        [Total Units],
        DATEADD ( DimDate[date], -7, DAY )
    )
RETURN
    DIVIDE ( CurrentUnits - PriorUnits, PriorUnits )

Reject Rate Flag =
IF ( [Reject Rate %] > 0.03, "Above target", "Within target" )
```

Use `DIVIDE` instead of `/` so empty selections return blank instead of an error. Keep measures in a dedicated `_Measures` table and set format strings on the measure, not the visual.

## Screenshot (placeholder)

> **Screenshot placeholder:** add `powerbi/screenshots/operations-overview.png` here once the `.pbix` is built from the sample data in `../data/`.
>
> Suggested caption / alt text: "Manufacturing operations overview (sample data): KPI cards for units produced, reject rate, downtime hours, availability, and on-time delivery across the top; weekly units-vs-target line chart and reject-rate-by-line bar chart in the middle; downtime stacked bar and shift-level detail table below. Slicers for date, plant, line, shift, and product on the left."
>
> Do not paste screenshots containing real plant, customer, or employee data.

## Build checklist

- [ ] Import sample CSV, set types in Power Query, remove duplicates/errors
- [ ] Build `DimDate`, mark as date table, create relationships
- [ ] Add measures above to `_Measures`, set formats
- [ ] Lay out overview page per wireframe; add Quality and Downtime pages
- [ ] Add slicers, drill-through, tooltips, and conditional formatting
- [ ] Export screenshot to `powerbi/screenshots/` and replace the placeholder above
- [ ] Save as `powerbi/manufacturing-dashboard.pbix` (optional; keep sample data only)
