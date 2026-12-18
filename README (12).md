# 02 · A/B Test Conversion Analyzer

**Level:** Advanced | **Skills:** Experiment design · SQL · Python statistics

## Business question
Does a new checkout experience improve conversion compared with the control?

## Practice data
6,000 primary records. Fictional randomized experiment with one independent observation per user. The example is for learning, not a live experiment.

| File | Fields | Rows |
|---|---|---:|
| `experiment.csv` | `user_id`, `variant`, `device`, `converted`, `revenue` | 6000 |

## Your tasks
1. Calculate absolute and relative conversion lift.
2. Run a two-sided two-proportion z-test using test_ab.py.
3. Review confidence interval, guardrails and practical significance before recommending rollout.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.
Run `python test_ab.py` for the statistical significance test and approximate 95% confidence interval.

## Worked findings
Treatment changes conversion by +3.90 percentage points (two-sided p=1.47e-07; 95% CI 2.45 to 5.35 pp). Reject equal conversion at alpha=0.05. Check practical impact and guardrails.

## Resume bullet template
Evaluated a simulated A/B test by comparing conversion rates, calculating relative lift and testing statistical significance with a two-proportion z-test.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- What is the difference between percentage points and relative lift?
- Why avoid repeatedly peeking at p-values?
- What assumptions underpin a two-proportion z-test?

**Important:** This is a simulated training project, not evidence of real business performance.
