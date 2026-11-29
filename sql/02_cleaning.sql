-- Build the clean table: drop weight (about 97% missing), relabel '?' as Unknown,
-- remove 3 rows with invalid gender. The raw table stays untouched.
CREATE OR REPLACE TABLE workspace.default.diabetic_clean AS
SELECT
  encounter_id,
  patient_nbr,
  CASE WHEN race = '?' THEN 'Unknown' ELSE race END AS race,
  gender,
  age,
  CASE WHEN medical_specialty = '?' THEN 'Unknown' ELSE medical_specialty END AS medical_specialty,
  time_in_hospital,
  num_lab_procedures,
  num_medications,
  number_inpatient,
  number_emergency,
  A1Cresult,
  readmitted
FROM workspace.default.diabetic_data
WHERE gender <> 'Unknown/Invalid';

SELECT COUNT(*) AS rows_after_cleaning
FROM workspace.default.diabetic_clean;