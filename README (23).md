# 04 · RFM Customer Segmentation

**Level:** Intermediate | **Skills:** CTEs · date math · customer segmentation

## Business question
Which customers should receive retention, loyalty or reactivation offers?

## Practice data
1,324 primary records. Synthetic order history, INR values, reference date 2026-12-01. Segmentation is rule-based, not clustering.

| File | Fields | Rows |
|---|---|---:|
| `orders.csv` | `order_id`, `customer_id`, `order_date`, `amount` | 1324 |

## Your tasks
1. Calculate recency, frequency and monetary value per customer.
2. Compare customer share against revenue share by segment.
3. Propose differentiated campaigns and evaluate your thresholds.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
Champions contributes the largest share of revenue (33.7%); compare segment size and value before choosing a campaign.

## Resume bullet template
Developed rule-based RFM segments from order history to prioritize high-value customers and identify reactivation opportunities.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- How would percentile-based RFM differ from fixed rules?
- Why must the reference date be fixed?
- How would you evaluate campaign success?

**Important:** This is a simulated training project, not evidence of real business performance.
