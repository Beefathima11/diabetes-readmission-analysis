SELECT number_inpatient,
       COUNT(*) AS total_stays,
       SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) AS early_readmits,
       ROUND(100.0 * SUM(CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS early_rate
FROM diabetic_analysis
GROUP BY number_inpatient
ORDER BY number_inpatient;