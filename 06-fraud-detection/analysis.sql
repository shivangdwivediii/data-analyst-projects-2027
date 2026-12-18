-- Fraud overview
SELECT COUNT(*) AS transactions,SUM(is_fraud) AS frauds,ROUND(100.0*AVG(is_fraud),2) AS fraud_pct FROM transactions;

-- Risk score distribution
WITH scored AS (SELECT *, (amount>=20000)+(new_device=1)+(foreign_txn=1)+(recent_attempts>=3)+(night_txn=1) AS score FROM transactions) SELECT score, COUNT(*) AS transactions, SUM(is_fraud) AS frauds, ROUND(100.0*AVG(is_fraud),2) AS fraud_pct FROM scored GROUP BY score ORDER BY score;

-- Rule evaluation by threshold
WITH scored AS (SELECT *, (amount>=20000)+(new_device=1)+(foreign_txn=1)+(recent_attempts>=3)+(night_txn=1) AS score FROM transactions), thresholds AS (SELECT 1 AS cutoff UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5), counts AS (SELECT cutoff,SUM(score>=cutoff AND is_fraud=1) AS tp,SUM(score>=cutoff AND is_fraud=0) AS fp,SUM(score<cutoff AND is_fraud=1) AS fn,SUM(score<cutoff AND is_fraud=0) AS tn FROM scored CROSS JOIN thresholds GROUP BY cutoff) SELECT cutoff,tp,fp,fn,tn,ROUND(100.0*tp/NULLIF(tp+fp,0),2) AS precision_pct,ROUND(100.0*tp/NULLIF(tp+fn,0),2) AS recall_pct FROM counts ORDER BY cutoff;
