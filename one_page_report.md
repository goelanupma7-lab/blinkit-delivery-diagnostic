# Blinkit Delivery SLA — Decision Report



## Headline


**Overall delivery SLA compliance is 79.01%, with critical bottlenecks in Whitefield–Lunch (42.63%) and Andheri–Evening (48.49%).

**

## Audience and Timeline



**Audience:** Delivery operations managers and city/cluster managers.
  
**Timeline:** Immediate investigation, followed by a 7-day improvement review.



## Data Source and Period



The analysis uses Blinkit delivery order data covering 5 October–1 November 2026. The SLA is defined as delivery within 10 minutes, inclusive (`delivery_minutes <= 10`). Cancelled orders are excluded from delivered-order compliance calculations.



## Decision Required



Prioritise operational investigation and corrective action for the lowest-performing delivery cells, while monitoring category-level and daily compliance.



## Key Findings

- 

Overall compliance is **79.01%** across delivered orders.

- Compliance declined from **80.97%** in the first seven days to **76.14%** in the last seven days.
- **Whitefield–Lunch** has the lowest cell compliance at **42.63%** (251 delivered orders).

- **Andheri–Evening** records **48.49%** (332 delivered orders), while **Koramangala–Evening** records **59.54%** (304 delivered orders).

- **Fruits & Vegetables** has the lowest category compliance at **62.40%**; Dairy & Bread leads at **84.74%**.


## Recommended Actions



1. **Investigate** staffing, dispatch and delivery allocation in Whitefield–Lunch and Andheri–Evening first.

2. **Review** evening operations in Koramangala and Powai to identify recurring bottlenecks.

3. **Audit** picking, packing and handover processes for Fruits & Vegetables orders.

4. **Monitor** daily compliance and compare the next seven days against the 79.01% overall baseline.



## Next Steps and Ownership


- **City Operations Managers:** Investigate the three weakest cells within 7 days.

- **Category Operations Team:** Review Fruits & Vegetables processes within 7 days.

- **Operations Analytics Team:** Publish a follow-up compliance review after 7 days.



## Evidence Paths

- 
`cluster_band_cells.csv` — cell-level compliance and ranking.

- `daily_compliance.csv` — daily trend.

- `category_compliance.csv` — category comparison.

- `kpi_summary.csv` — overall and seven-day KPIs.

- `focus_delivery_minutes.csv` — delivery-minute distributions for selected cells.



## Limitations



Daily compliance figures are based on approximately 200 delivered orders per day and may be noisy. The data identifies where performance is weak but does not establish the cause. Operational causes remain unknown until investigated.