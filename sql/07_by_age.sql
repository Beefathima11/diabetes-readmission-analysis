SELECT age,
       COUNT(*) AS total_stays,
       SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS early_readmits,
       ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS early_rate
FROM diabetic_analysis
GROUP BY age
ORDER BY age;