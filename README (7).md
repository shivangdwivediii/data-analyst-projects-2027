# 01 · E-commerce Executive Sales Dashboard

**Level:** Advanced | **Skills:** KPI design · time series · margin analysis

## Business question
How is the business performing across revenue, profitability and customer experience?

## Practice data
2,500 primary records. Synthetic 2026 sales, INR. Profit is net revenue less simulated cost; it excludes operating expenses and taxes.

| File | Fields | Rows |
|---|---|---:|
| `orders.csv` | `order_id`, `order_date`, `category`, `region`, `quantity`, `unit_price`, `discount`, `net_revenue`, `cost`, `late_delivery`, `review_score` | 2500 |

## Your tasks
1. Create a KPI scorecard and monthly trend.
2. Compare category revenue and profitability; calculate average order value.
3. Analyze review scores by delivery status and write three executive recommendations.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
Late orders average 3.15/5 versus 4.27/5 for on-time orders. This association warrants a delivery improvement investigation.

## Resume bullet template
Built an executive e-commerce dashboard integrating sales, gross profit, margin and delivery-related review metrics to communicate business performance.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why calculate margin from totals instead of averaging row margins?
- How do discounts affect profit?
- How would you design the dashboard for executive decision-making?

**Important:** This is a simulated training project, not evidence of real business performance.
