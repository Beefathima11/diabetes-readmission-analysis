SELECT A1Cresult,
       COUNT(*) AS total_stays,
       SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS early_readmits,
       ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS early_rate
FROM diabetic_analysis
GROUP BY A1Cresult
ORDER BY total_stays DESC;