# Diabetes 130-US Hospitals: 30-Day Readmission Analysis
>> 
>> SQL (Databricks) and Power BI analysis of early readmission among diabetic patients across 130 US hospitals.
>> 
>> ![Dashboard](powerbi/dashboard.png)
>> 
>> ## Objective
>> 
>> Find which patient and hospital-stay factors are linked to **early readmission** (a readmission within 30 days of discharge), so hospitals can spot higher-risk patients sooner.
>> 
>> ## Dataset
>> 
>> - **Source:** Diabetes 130-US Hospitals for Years 1999-2008 (UCI Machine Learning Repository)
>> - **Size:** 101,763 hospital stays
>> - **After cleaning:** 99,340 stays
>> 
>> ## Tools
>> 
>> - **Databricks SQL:** data cleaning, joins, aggregation
>> - **Power BI:** dashboard built on summary tables exported from SQL
>> - **Git / GitHub:** version control
>> 
>> ## Data Cleaning
>> 
>> I removed 2,423 stays where the patient died or was discharged to hospice (discharge codes 11, 13, 14, 19, 20, 21). These patients cannot be readmitted, so keeping them would understate the true readmission rates.
>> 
>> I built a clean table, `diabetic_analysis`, and a lookup table, `admission_type`, joined with `LEFT JOIN` to turn IDs into readable labels.
>> 
>> ## Key Findings
>> 
>> **1. Prior inpatient visits are the strongest signal.**
>> Early readmission rises from **8.59%** (0 prior visits) to **31.98%** (5 prior visits).
>> 
>> **2. HbA1c testing was rare, and rates were similar across groups.**
>> The test was not done in about **83%** of stays, and readmission rates were similar across the tested groups.
>> 
>> **3. Age:** [add your finding, e.g. which age group had the highest early readmission rate]
>> 
>> **4. Length of stay:** [add your finding, e.g. how the rate changes with days in hospital]
>> 
>> > **Definition:** Early readmission rate = share of stays followed by a readmission within 30 days.
>> 
>> ## Dashboard
>> 
>> ![Dashboard](powerbi/dashboard.png)
>> 
>> The dashboard uses five summary CSVs from the SQL analysis (see `results/`). Each chart title states its finding.
>> 
>> ## SQL Highlights
>> 
>> | Step | Screenshot |
>> |------|------------|
>> | Cleaned table (exclusions applied) | ![Cleaning](screenshots/01_cleaning.png) |
>> | Admission type lookup and JOIN | ![Join](screenshots/02_admission_join.png) |
>> | Readmission by prior visits | ![Prior visits](screenshots/03_prior_visits.png) |
>> | Readmission by HbA1c result | ![HbA1c](screenshots/07_hba1c.png) |
>> 
>> *(Rename the image links to match your actual filenames.)*
>> 
>> ## Repository Structure
>> 
>> ```
>> diabetes-readmission-analysis/
>> ├── sql/            # SQL scripts (run in order)
>> ├── screenshots/    # Query outputs from Databricks
>> ├── results/        # Summary CSVs used in Power BI
>> ├── powerbi/        # Dashboard image
>> └── README.md
>> ```
>> 
>> ## How to Reproduce
>> 
>> 1. Download the dataset from the UCI repository.
>> 2. Upload it to Databricks and create the raw table.
>> 3. Run the scripts in `sql/` in order, one query at a time.
>> 4. Export the summary tables as CSV and load them into Power BI.
>> 
>> ## Limitations
>> 
>> - The data covers 1999-2008, so practices may have changed.
>> - Findings show association, not causation.
>> - The dashboard uses summary tables rather than a star schema, so slicers don't cross-filter between charts.
>> 
>> ## Author
>> 
>> **Beefathima** | Data Analyst
>> [www.linkedin.com/in/fathimaanees] | [fathima.hameed245@gmail.com]