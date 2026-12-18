-- Delivery scorecard
SELECT COUNT(*) AS orders,ROUND(100.0*AVG(actual_days>promised_days),1) AS late_pct,ROUND(AVG(actual_days-promised_days),2) AS avg_gap_days FROM orders;

-- Late rate by service
SELECT service,COUNT(*) AS orders,ROUND(100.0*AVG(actual_days>promised_days),1) AS late_pct FROM orders GROUP BY service ORDER BY late_pct DESC;

-- Service-region breakdown
SELECT region,service,COUNT(*) AS orders,ROUND(AVG(actual_days),2) AS avg_actual_days,ROUND(100.0*AVG(actual_days>promised_days),1) AS late_pct FROM orders GROUP BY region,service ORDER BY late_pct DESC;
