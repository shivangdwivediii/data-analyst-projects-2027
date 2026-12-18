-- Cleaning scorecard
WITH normalized AS (
 SELECT s.sale_id,s.sale_date,m.item,m.price,
 CASE WHEN TRIM(s.quantity)<>'' THEN CAST(s.quantity AS INTEGER)
      WHEN TRIM(s.total)<>'' AND CAST(s.total AS INTEGER)%m.price=0 THEN CAST(s.total AS INTEGER)/m.price END AS qty,
 s.total,s.unit_price
 FROM sales s LEFT JOIN menu m ON LOWER(TRIM(s.item))=LOWER(m.item)
), checked AS (
 SELECT *, CASE WHEN item IS NULL THEN 'Unknown item'
 WHEN qty IS NULL OR qty<=0 THEN 'Missing quantity'
 WHEN TRIM(unit_price)<>'' AND CAST(unit_price AS INTEGER)<>price THEN 'Price conflict'
 WHEN TRIM(total)<>'' AND CAST(total AS INTEGER)<>qty*price THEN 'Total conflict'
 ELSE 'Valid' END AS status FROM normalized
) SELECT COUNT(*) AS raw_rows, SUM(status='Valid') AS valid_rows, ROUND(100.0*SUM(status='Valid')/COUNT(*),1) AS kept_pct, SUM(CASE WHEN status='Valid' THEN qty*price ELSE 0 END) AS clean_revenue FROM checked;

-- Validation outcomes
WITH normalized AS (
 SELECT s.sale_id,s.sale_date,m.item,m.price,
 CASE WHEN TRIM(s.quantity)<>'' THEN CAST(s.quantity AS INTEGER)
      WHEN TRIM(s.total)<>'' AND CAST(s.total AS INTEGER)%m.price=0 THEN CAST(s.total AS INTEGER)/m.price END AS qty,
 s.total,s.unit_price
 FROM sales s LEFT JOIN menu m ON LOWER(TRIM(s.item))=LOWER(m.item)
), checked AS (
 SELECT *, CASE WHEN item IS NULL THEN 'Unknown item'
 WHEN qty IS NULL OR qty<=0 THEN 'Missing quantity'
 WHEN TRIM(unit_price)<>'' AND CAST(unit_price AS INTEGER)<>price THEN 'Price conflict'
 WHEN TRIM(total)<>'' AND CAST(total AS INTEGER)<>qty*price THEN 'Total conflict'
 ELSE 'Valid' END AS status FROM normalized
) SELECT status, COUNT(*) AS rows FROM checked GROUP BY status ORDER BY rows DESC;

-- Cleaned sales output
WITH normalized AS (
 SELECT s.sale_id,s.sale_date,m.item,m.price,
 CASE WHEN TRIM(s.quantity)<>'' THEN CAST(s.quantity AS INTEGER)
      WHEN TRIM(s.total)<>'' AND CAST(s.total AS INTEGER)%m.price=0 THEN CAST(s.total AS INTEGER)/m.price END AS qty,
 s.total,s.unit_price
 FROM sales s LEFT JOIN menu m ON LOWER(TRIM(s.item))=LOWER(m.item)
), checked AS (
 SELECT *, CASE WHEN item IS NULL THEN 'Unknown item'
 WHEN qty IS NULL OR qty<=0 THEN 'Missing quantity'
 WHEN TRIM(unit_price)<>'' AND CAST(unit_price AS INTEGER)<>price THEN 'Price conflict'
 WHEN TRIM(total)<>'' AND CAST(total AS INTEGER)<>qty*price THEN 'Total conflict'
 ELSE 'Valid' END AS status FROM normalized
) SELECT sale_id,sale_date,item,price AS unit_price,qty AS quantity,qty*price AS total FROM checked WHERE status='Valid' ORDER BY sale_id;
