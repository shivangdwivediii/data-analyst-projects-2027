# 05 · Delivery SLA & Supply Chain Analysis

**Level:** Intermediate | **Skills:** SLA metrics · variance · aggregation

## Business question
Which shipping services and regions are most likely to miss delivery promises?

## Practice data
1,400 primary records. All orders and service levels are simulated. A positive SLA gap means delivery took longer than promised.

| File | Fields | Rows |
|---|---|---:|
| `orders.csv` | `order_id`, `region`, `service`, `promised_days`, `actual_days`, `order_value` | 1400 |

## Your tasks
1. Compare promised versus actual delivery time.
2. Identify high-volume combinations with repeated SLA misses.
3. Suggest changes to service commitments or operations.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
Express has the highest late-delivery rate (69.8%); test whether the promised service window is realistic.

## Resume bullet template
Analyzed order-level delivery SLA performance in SQL, isolating high-risk service and regional combinations to support operational improvements.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why distinguish lateness rate from average delay?
- How should cancelled orders be handled?
- How would you identify a carrier-level root cause?

**Important:** This is a simulated training project, not evidence of real business performance.
