# 10 · Rental Market Pricing Analysis

**Level:** Beginner | **Skills:** GROUP BY · CASE · pricing analysis

## Business question
What drives nightly rental prices across cities and room types?

## Practice data
800 primary records. Synthetic rental listings; availability is not actual occupancy. Prices are in INR.

| File | Fields | Rows |
|---|---|---:|
| `listings.csv` | `listing_id`, `host_id`, `city`, `room_type`, `nightly_price`, `available_days`, `rating` | 800 |

## Your tasks
1. Compare like-for-like room types within cities.
2. Calculate median price as an extension and compare it with the mean.
3. Recommend a launch price range and state assumptions.

## Run the solution
Open a terminal in this folder and run `python run_analysis.py` (Python 3.9+, no third-party packages). For a SQL GUI, create the tables with the types in `schema.json`, import the CSVs, and run `analysis.sql`. Open `dashboard.html` in a browser for the worked example.

## Worked findings
Mumbai has the highest average nightly rate (₹4,468) in the simulated sample; compare room-type mix before attributing the gap to city.

## Resume bullet template
Analyzed rental pricing across five cities using SQL, comparing room types and host concentration to identify pricing opportunities.

Adapt this only after completing the project; describe the work you actually performed.

## Interview practice
- Why might mean price differ from median?
- How would you control for location and amenities?
- What does availability tell you, and what does it not tell you?

**Important:** This is a simulated training project, not evidence of real business performance.
