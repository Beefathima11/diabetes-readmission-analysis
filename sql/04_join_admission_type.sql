-- Lookup table for admission type, then JOIN to show early readmission rate by type
CREATE OR REPLACE TABLE admission_type AS
SELECT * FROM VALUES
 (1,'Emergency'),(2,'Urgent'),(3,'Elective'),(4,'Newborn'),
 (5,'Not Available'),(6,'NULL'),(7,'Trauma Center'),(8,'Not Mapped')
AS t(admission_type_id, admission_type);

SELECT a.admission_type,
       COUNT(*) AS total_stays,
       SUM(CASE WHEN d.readmitted = '<30' THEN 1 ELSE 0 END) AS early_readmits,
       ROUND(100.0 * SUM(CASE WHEN d.readmitted = '<30' THEN 1 ELSE 0 END) / COUNT(*), 2) AS early_rate
FROM diabetic_analysis d
LEFT JOIN admission_type a
  ON d.admission_type_id = a.admission_type_id
GROUP BY a.admission_type
ORDER BY total_stays DESC;