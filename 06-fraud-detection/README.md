# 06 · Credit Card Fraud Risk Rules

**Level:** Intermediate | **Skills:** CASE · confusion matrix · precision/recall

## Business question
How well can simple risk flags identify fraudulent transactions?

## Practice data
4,000 primary records. Simulated fraud labels and risk factors; performance is illustrative and not validated on real-world or held-out data. Not a production fraud system.

| File | Fields | Rows |
|---|---|---:|
| `transactions.csv` | `transaction_id`, `amount`, `new_device`, `foreign_txn`, `recent_attempts`, `night_txn`, `is_fraud` | 4000 |

## Your tasks
1. Score transactions using five transparent risk indicators.
2. Compare precision and recall at different thresholds.
3. Recommend a cutoff using assumed review capacity and missed-fraud cost.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
A score threshold of 3 yields 91.43% precision and 75% recall in this simulated sample. Review other cutoffs before deciding.

## Resume bullet template
Evaluated a transparent transaction risk-scoring rule in SQL using confusion matrices, precision, recall and threshold trade-offs.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why is accuracy misleading for rare fraud?
- How would you avoid data leakage?
- What changes when review capacity is limited?

**Important:** This is a simulated training project, not evidence of real business performance.
