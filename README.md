# 09 · Cafe Sales Data Cleaning

**Level:** Beginner | **Skills:** CTEs · JOIN · NULL handling · validation

## Business question
Can inconsistent raw sales records be turned into a reliable transaction dataset?

## Practice data
600 primary records. Synthetic raw data deliberately contains missing fields, inconsistent casing and totals. Menu prices are authoritative. Revenue is INR.

| File | Fields | Rows |
|---|---|---:|
| `sales.csv` | `sale_id`, `sale_date`, `item`, `unit_price`, `quantity`, `total` | 600 |
| `menu.csv` | `item`, `price` | 6 |

## Your tasks
1. Inspect missing values and normalize product names.
2. Recover price using menu and quantity only where supported.
3. Quarantine inconsistent rows; export the valid rows from query 3.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
The validation pipeline retains 93.8% of raw transactions; unresolved inconsistencies are quarantined rather than silently repaired.

## Resume bullet template
Built a SQL data-quality pipeline using reference-table joins, missing-value recovery and transaction-level validation.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- When should missing data be imputed instead of removed?
- How would you check for duplicate transaction IDs?
- Why keep rejected records for audit?

**Important:** This is a simulated training project, not evidence of real business performance.
