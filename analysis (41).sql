-- Overall funnel
SELECT COUNT(*) AS sessions, SUM(purchase) AS purchases, ROUND(100.0*AVG(purchase),2) AS conversion_pct FROM sessions;

-- Stage volumes
SELECT 'Visit' AS stage,SUM(visit) AS sessions FROM sessions UNION ALL SELECT 'Product view',SUM(product_view) FROM sessions UNION ALL SELECT 'Cart',SUM(add_to_cart) FROM sessions UNION ALL SELECT 'Checkout',SUM(checkout) FROM sessions UNION ALL SELECT 'Purchase',SUM(purchase) FROM sessions;

-- Monthly device conversion
SELECT month,device,COUNT(*) AS sessions, ROUND(100.0*SUM(add_to_cart)/NULLIF(SUM(product_view),0),2) AS view_to_cart_pct, ROUND(100.0*SUM(purchase)/NULLIF(SUM(checkout),0),2) AS checkout_to_purchase_pct, ROUND(100.0*AVG(purchase),2) AS conversion_pct FROM sessions GROUP BY month,device ORDER BY month,device;
