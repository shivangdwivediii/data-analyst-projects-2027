-- Overall attrition
SELECT COUNT(*) AS employees, SUM(attrition='Yes') AS leavers, ROUND(100.0*AVG(attrition='Yes'),1) AS attrition_pct FROM employees;

-- Attrition by department
SELECT department, COUNT(*) AS employees, ROUND(100.0*AVG(attrition='Yes'),1) AS attrition_pct FROM employees GROUP BY department ORDER BY attrition_pct DESC;

-- Overtime and satisfaction
SELECT overtime, CASE WHEN satisfaction<=2 THEN 'Low' ELSE 'Medium/high' END AS satisfaction_group, COUNT(*) AS employees, ROUND(100.0*AVG(attrition='Yes'),1) AS attrition_pct FROM employees GROUP BY 1,2 ORDER BY 1,2;
