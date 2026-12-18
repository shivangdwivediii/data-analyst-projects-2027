-- Experiment summary
WITH stats AS (SELECT SUM(CASE WHEN variant='Control' THEN 1 ELSE 0 END) AS n_c,SUM(CASE WHEN variant='Control' THEN converted ELSE 0 END) AS x_c,SUM(CASE WHEN variant='Treatment' THEN 1 ELSE 0 END) AS n_t,SUM(CASE WHEN variant='Treatment' THEN converted ELSE 0 END) AS x_t FROM experiment) SELECT n_c,x_c,n_t,x_t,ROUND(100.0*x_c/n_c,3) AS control_pct,ROUND(100.0*x_t/n_t,3) AS treatment_pct,ROUND(100.0*(1.0*x_t/n_t-1.0*x_c/n_c),3) AS lift_pp,ROUND(100.0*((1.0*x_t/n_t)/(1.0*x_c/n_c)-1),2) AS relative_lift_pct FROM stats;

-- Conversion by variant
SELECT variant,COUNT(*) AS users,SUM(converted) AS conversions,ROUND(100.0*AVG(converted),3) AS conversion_pct FROM experiment GROUP BY variant ORDER BY variant;

-- Device guardrail breakdown
SELECT variant,device,COUNT(*) AS users,ROUND(100.0*AVG(converted),3) AS conversion_pct,ROUND(AVG(revenue),2) AS revenue_per_user FROM experiment GROUP BY variant,device ORDER BY device,variant;
