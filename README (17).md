# 03 · Customer Cohort Retention

**Level:** Advanced | **Skills:** CTEs · cohort joins · date offsets

## Business question
How many customers return after their first purchase, and how does retention change over time?

## Practice data
968 primary records. Simulated January–June 2026 observation window; cohort means first observed purchase, not necessarily first lifetime purchase.

| File | Fields | Rows |
|---|---|---:|
| `orders.csv` | `order_id`, `customer_id`, `order_date`, `amount` | 968 |

## Your tasks
1. Assign each customer to their first observed purchase month.
2. Calculate cohort retention by month offset; leave future periods blank.
3. Build a cohort heatmap from query 3 and discuss censoring.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
Across eligible cohorts, month-one weighted retention is 42.8%. Later offsets use fewer cohorts, so compare like-for-like periods.

## Resume bullet template
Constructed a cohort-based retention model using first-purchase dates, activity offsets and cohort-size-weighted retention rates.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why should future cohort periods not be zero-filled?
- How is repeat purchase rate different from month-one retention?
- How can left censoring affect cohorts?

**Important:** This is a simulated training project, not evidence of real business performance.
