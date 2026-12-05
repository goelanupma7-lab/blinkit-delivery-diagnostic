Dashboard Specification — Blinkit Delivery SLA

1. Dashboard Overview
Dashboard title: BLINKIT DELIVERY SLA — PERFORMANCE DASHBOARD
Purpose: Identify delivery SLA performance trends, bottleneck delivery cells, and category-level differences.
Data sources:

~
daily_compliance.csv

~
cluster_band_cells.csv

~
category_compliance.csv

~
kpi_summary.csv



Dashboard size: Fixed, 1200 × 1500 pixels.

2. Worksheet Specifications


W1 — Daily Trend

Data source: 
~daily_compliance.csv
~

Columns: order_date (Exact Date, Continuous)
~

Rows: compliance_pct
~

Marks: Line
~

Labels: Mark labels enabled
~

Formatting: Percentage, 2 decimal places
~

Annotation 1: Lowest compliance: 72.86% on 31 October 2026.


~Annotation 2: Last 7 days (26 October–1 November): compliance remained weak, ending at 73.91%

Recorded values:


~
First day (5 October): 76.50%

~
Last day (1 November): 73.91%


~Lowest day (31 October): 72.86%

W2 — Cluster-Band Cells


~
Data source: cluster_band_cells.csv


~Rows: cell_label

~
Columns: compliance_pct

~
Marks: Horizontal bar

~
Sort: Ascending by compliance percentage


~Labels: Enabled

~
Colour grouping: Bottleneck cells highlighted in red; other cells in orange.



Three highlighted bottlenecks:

:: Whitefield – Lunch: 42.63%

:: 
Andheri – Evening: 48.49%


:: Koramangala – Evening: 59.54%



W3 — Worst N

Data source:

>) cluster_band_cells.csv

>) 
Rows: cell_label

>) 
Columns: compliance_pct

>) 
Marks: Horizontal bar


>) Sort: Ascending


>) Labels: Enabled


>) Parameter: N - Worst Cells

>) 
Data type: Integer

>) 
Current value: 3

>) 
Minimum: 3

>) 
Maximum: 7

>)
Step size: 1


>)
Calculated field: Show Worst N


                  RANK_UNIQUE(AVG([compliance_pct]), 'asc') <= [N - Worst Cells]



The calculated field is placed on Filters and set to True.


Values at N = 3:


Whitefield – Lunch: 42.63%


Andheri – Evening: 48.49%


Koramangala – Evening: 59.54%


Values at N = 5:


Whitefield – Lunch: 42.63%


Andheri – Evening: 48.49%


Koramangala – Evening: 59.54%


Powai – Evening: 74.26%


Powai – Lunch: 77.87%



W4 — Category Compliance

Data source: 

category_compliance.csv


Rows: category


Columns: compliance_pct


Marks: Horizontal bar


Sort: Ascending


Labels: Enabled


Colour: Fruits & Vegetables highlighted in red; remaining categories in grey.


Number format: Percentage, 2 decimal places.



Recorded values:



Fruits & Vegetables: 62.40%


Household: 81.63%


Snacks & Beverages: 83.56%


Personal Care: 84.57%


Dairy & Bread: 84.74%



W5 — Big Numbers



Data source: kpi_summary.csv



Three separate text-mark worksheets display:



Worksheet                                                                

Field                                                        

Displayed value


W5 Overall Compliance                             

overall_compliance_pct                                              

79.01%


W5 First 7Days                                                

first_7_days_pct                                                       

80.97%


W5 Last 7 Days                                                

last_7_days_pct

                                                       76.14%



Each view uses Text marks, with a descriptive title and a prominently formatted KPI value.



3. Dashboard Assembly and Interactivity



Worksheet arrangement:



Dashboard title


Overall Compliance KPI


First 7 Days KPI


Last 7 Days KPI


W1 Daily Trend


W2 Cluster-Band Cells


W3 Worst N


W4 Category Compliance



City filter:



Field: city


Available values: Bengaluru and Mumbai


Displayed on the dashboard through W2.


Applied to W2 only using Apply to Worksheets → Selected Worksheets.


W1, W3, W4 and W5 are not affected by the City filter.



Click-to-filter interaction:



Source worksheet: W2 Cluster-Band Cells


Target worksheet: W3 Worst N


Trigger: Select


Clearing selection: Show all values



Interaction test: Selecting Whitefield – Lunch in W2 filters W3 to show only Whitefield – Lunch at 42.63%.



4. Five-Point Data Story


1. 
Overall Performance: Overall SLA compliance is 79.01%, indicating that approximately one-fifth of delivered orders miss the 10-minute SLA.


2. Daily Trend: Compliance decreased from 76.50% on 5 October to 73.91% on 1 November, reaching a low of 72.86% on 31 October.

3. 
Delivery Bottlenecks: Whitefield – Lunch (42.63%), Andheri – Evening (48.49%) and Koramangala – Evening (59.54%) are the three weakest cells.


4. Worst Three Cells: The three weakest delivery cells all fall below 60% compliance and require operational investigation.


5. Category Performance: Fruits & Vegetables has the lowest category compliance at 62.40%, while Dairy & Bread leads at 84.74%.



5. Interpretation



The dashboard identifies an overall compliance level of 79.01%, a decline in the final seven days compared with the first seven days, and substantial variation across delivery cells and product categories.

 

The results identify where investigation should be prioritised. They do not establish the operational causes of poor compliance.

Important: W3 currently uses a parameter-driven rank calculation, which successfully displays the lowest N cells. It is not a native Tableau Top-and-Bottom filter, so don't describe it as one.