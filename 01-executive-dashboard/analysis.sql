-- Executive scorecard
SELECT COUNT(*) AS orders,ROUND(SUM(net_revenue),2) AS revenue,ROUND(SUM(net_revenue-cost),2) AS profit,ROUND(100.0*SUM(net_revenue-cost)/SUM(net_revenue),1) AS margin_pct,ROUND(AVG(net_revenue),2) AS avg_order_value FROM orders;

-- Monthly revenue
SELECT substr(order_date,1,7) AS month,ROUND(SUM(net_revenue),0) AS revenue FROM orders GROUP BY month ORDER BY month;

-- Category profitability
SELECT category,ROUND(SUM(net_revenue),0) AS revenue,ROUND(SUM(net_revenue-cost),0) AS profit,ROUND(100.0*SUM(net_revenue-cost)/SUM(net_revenue),1) AS margin_pct FROM orders GROUP BY category ORDER BY revenue DESC;

-- Delivery and reviews
SELECT CASE WHEN late_delivery=1 THEN 'Late' ELSE 'On time' END AS delivery_status,COUNT(*) AS orders,ROUND(AVG(review_score),2) AS avg_review FROM orders GROUP BY delivery_status;
