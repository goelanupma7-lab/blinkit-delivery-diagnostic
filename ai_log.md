# AI Usage Log — Blinkit Delivery SLA Project



## 1. Task

Use

 AI assistance to help analyse Blinkit delivery SLA performance, interpret SQL and spreadsheet outputs, design Tableau visualisations, and prepare a dashboard specification and decision report.



## 2. Context



The project analyses delivery performance from 5 October to 1 November 2026. The SLA target is delivery within 10 minutes, inclusive (`delivery_minutes <= 10`). The analysis includes daily compliance, cluster-band cells, category compliance, selected delivery-minute distributions, and summary KPIs.



## 3. Constraints

-

 Use the supplied project database and required CSV exports.

- Preserve the required file names, fields, and output formats.

- Do not manually edit exported CSV data.

- Exclude cancelled orders from delivered
-order compliance calculations.

- Distinguish observed results from possible explanations.

- Do not claim operational causes without supporting evidence.



## 4. Format

Produce:
-

 SQL queries and required CSV exports.

- Spreadsheet statistics and a heat table.

- Five Tableau worksheet sections, a dashboard, and a five-point data story.

- `docs/dashboard_spec.md`

- `docs/one_page_report.md`

- `ai_log.md`



## 5. First-Draft Problems and Prompt Changes



**Problem 1 — SLA boundary ambiguity
**

The initial interpretation needed clarification about whether a delivery taking exactly 10 minutes meets the SLA.

**Prompt change:** Explicitly define the SLA as `delivery_minutes <= 10` and compare it with strict `<10`.



**Correction:** The inclusive result is 79.01%, while the strict result is 57.75%, a difference of 21.26 percentage points.



**Problem 2 — Dashboard colour grouping
**

The initial Tableau colour assignment gave every category a separate colour instead of highlighting Fruits & Vegetables and grouping the remaining categories.



**Prompt change:** Request instructions to create a category group with Fruits & Vegetables separate and the other four categories combined.



**Correction:** The final W4 chart uses red for Fruits & Vegetables and grey for the other categories.



**Problem 3 — Dashboard filter scope

**

The City filter needed to affect W2 only, while selecting a W2 bar needed to filter W3.



**Prompt change:** Specify the source worksheet, target worksheet, and filter scope separately.



**Correction:** The City filter was restricted to W2, and a W2-to-W3 filter action was configured and tested.



## 6. Validation Note


**Title:** Blinkit Delivery SLA Performance Analysis



**Sources used:** Supplied SQLite database and the five required CSV exports: `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `kpi_summary.csv`, and `focus_delivery_minutes.csv`.



**AI usage:** AI assisted with SQL guidance, formula explanations, interpretation, Tableau setup instructions, report drafting, and documentation.



**Manual checks performed:**

- Checked SQL query outputs and CSV row counts and column names.

- Checked the database integrity and foreign-key results.

- Checked the three selected cells' statistics against Part B results.

- Checked spreadsheet reconciliation results.

- Checked the daily, category, cell-level, and KPI values used in the report.

- Tested the W2-to-W3 interaction using Whitefield–Lunch.

- Tested that the City filter affects W2 only.

- Checked that the Tableau story contains five points.



**Changes made:** Corrected the SLA boundary definition, grouped category colours, restricted the City filter scope, and documented the parameter-driven Worst N calculation.



**Analysis limits:** Daily figures are based on approximately 200 delivered orders and may be noisy. The available data identifies performance differences but does not establish their operational causes.