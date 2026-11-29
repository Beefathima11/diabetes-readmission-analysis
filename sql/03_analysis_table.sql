-- Analysis table: excludes patients who died or went to hospice (cannot be readmitted)
-- and adds discharge and admission IDs from the raw table.
CREATE OR REPLACE TABLE diabetic_analysis AS
SELECT c.*,
       d.discharge_disposition_id,
       d.admission_type_id
FROM diabetic_clean c
JOIN diabetic_data d
  ON c.encounter_id = d.encounter_id
WHERE d.discharge_disposition_id NOT IN (11, 13, 14, 19, 20, 21);

-- Row count check: how many stays were removed
SELECT
  (SELECT COUNT(*) FROM diabetic_clean) AS before_rows,
  (SELECT COUNT(*) FROM diabetic_analysis) AS after_rows;