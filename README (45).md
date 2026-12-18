# 08 · Employee Attrition Dashboard

**Level:** Beginner | **Skills:** CASE · segment rates · KPI reporting

## Business question
Which employee groups experience higher attrition, and where should HR investigate?

## Practice data
1,000 primary records. All employee records are fictional. Attrition is an outcome flag in a simulated snapshot, not an annualized turnover rate.

| File | Fields | Rows |
|---|---|---:|
| `employees.csv` | `employee_id`, `department`, `age`, `tenure_years`, `monthly_salary`, `overtime`, `satisfaction`, `attrition` | 1000 |

## Your tasks
1. Compare attrition rates, not just counts.
2. Segment overtime by satisfaction to identify associations.
3. Propose an HR investigation without claiming causation.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
HR has the highest observed attrition rate (20%); investigate overtime and satisfaction, not causation.

## Resume bullet template
Created an HR analytics dashboard using segmented attrition rates and overtime/satisfaction breakdowns to prioritize retention investigations.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why are counts alone misleading?
- How would you assess confounding factors?
- What privacy controls are necessary for employee data?

**Important:** This is a simulated training project, not evidence of real business performance.
