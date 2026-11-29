-- Data quality checks on the raw table: structure, row counts, missing values
DESCRIBE workspace.default.diabetic_data;

SELECT * FROM workspace.default.diabetic_data LIMIT 10;

SELECT COUNT(*) AS total_stays,
       COUNT(DISTINCT patient_nbr) AS unique_patients
FROM workspace.default.diabetic_data;

SELECT race, COUNT(*) AS total
FROM workspace.default.diabetic_data
GROUP BY race
ORDER BY total DESC;

SELECT gender, COUNT(*) AS total
FROM workspace.default.diabetic_data
GROUP BY gender
ORDER BY total DESC;

SELECT weight, COUNT(*) AS total
FROM workspace.default.diabetic_data
GROUP BY weight
ORDER BY total DESC;

SELECT medical_specialty, COUNT(*) AS total
FROM workspace.default.diabetic_data
GROUP BY medical_specialty
ORDER BY total DESC;