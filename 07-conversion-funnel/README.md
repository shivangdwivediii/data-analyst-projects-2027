# 07 · Website Conversion Funnel

**Level:** Intermediate | **Skills:** Funnel metrics · conditional aggregation · segmentation

## Business question
At which step are shoppers dropping out, and does conversion differ by device?

## Practice data
2,400 primary records. Funnel flags are nested by construction and represent one session each; no event timestamps are available.

| File | Fields | Rows |
|---|---|---:|
| `sessions.csv` | `session_id`, `month`, `device`, `source`, `visit`, `product_view`, `add_to_cart`, `checkout`, `purchase` | 2400 |

## Your tasks
1. Compute step-to-step drop-off percentages.
2. Investigate month and device breakdowns.
3. Propose one test to address the largest bottleneck.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
The largest relative drop-off is Product view → Cart (57.2% of sessions at the earlier stage). Review device and month patterns next.

## Resume bullet template
Built a multi-stage SQL funnel and segmented conversion by month and device to diagnose checkout and product-page drop-offs.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- What is the difference between session and user conversion?
- How would you handle events arriving out of order?
- How do you validate a suspected tracking issue?

**Important:** This is a simulated training project, not evidence of real business performance.
