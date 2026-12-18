# Heart Disease Risk from Health Check-ups

**10K check-ups: blood pressure, cholesterol, glucose, ECG and diagnosis.**

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, AI-written text, and AI/ML training data with known truth (the true rule behind every label, the best score a model can reach, and every planted problem labelled). Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has a broad library of built-in generators for realistic test data. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

10,000 health check-ups of adults aged 30 to 85, from January 2024 to September 2026, one row each. Every visit records the body (height, weight, BMI, waist), lifestyle (smoking, alcohol, activity, diet, sleep), history (family history, diabetes), measurements (blood pressure, resting heart rate, cholesterol, triglycerides, glucose, HbA1c, CRP), medication (blood pressure tablets, statins), symptoms and tests (chest pain, exercise angina, maximum heart rate, ST depression, ECG), a simple 10-year risk estimate and whether the person has heart disease.

| | |
|---|---|
| Tables | 1 |
| Rows | 10,000 |
| Full data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/heart-disease-risk-from-health-checkups): a CSV file, the same rows as an Excel workbook, and a SQLite database |
| Sample in this folder | [`sample/`](sample/), a connected slice of up to 1,000 rows per table |
| Licence | [CC BY 4.0](../LICENSE): free to use, share and adapt, with credit |
| Made with | [GenerateRealData](https://www.generaterealdata.com/industries/healthcare/?ref=github), a synthetic data generator for every kind of data (SQL databases, NoSQL, knowledge graphs, time series, documents, and AI/ML training data with known truth), with built-in generators for realistic values and rules; fully synthetic, no real records |

## What makes it useful

- A diagnosis you can learn: the chance of heart disease climbs with the risk estimate (age, sex, smoking, blood pressure, cholesterol, HDL, diabetes, family history) and is multiplied by what the symptoms and tests show. 15.7% have heart disease, and a gradient-boosting model reaches ROC AUC 0.84 on held-out visits (the risk estimate alone: 0.83).
- Measured gradients: 1% of people in the low risk group have heart disease against 61% in the high group; 2% in their 30s against 43% in their 70s; 38% with typical angina against 12% without symptoms; 20% of men and 12% of women.
- Medical formulas hold on every row: BMI from height and weight, LDL by the Friedewald formula, HbA1c from glucose (the ADAG formula) and hypertension from 140/90. People on statins have lower cholesterol (178 against 199 mg/dL).
- 36 columns across body, lifestyle, labs, symptoms and tests, with no missing values: room for feature selection and medical-style exploratory analysis.
- 12 rules are checked with SQL and all hold.

**Good for:** Binary classification: predict heart disease; Exploratory analysis of cardiovascular risk factors; Feature selection on correlated clinical columns; SQL practice with bands and pivots; Teaching what a model can and cannot say about causes.

## Tables

| Table | Rows | What it holds |
|---|---:|---|
| `checkups` | 10,000 | One row per check-up: the only table. |

## Rules you can rely on

12 rules were checked on the full dataset and all 12 hold. Each rule is a query that counts the rows breaking it, and every count is 0. The queries are in [`checks.sql`](checks.sql).

- checkups.visit_id is unique
- Ages are 30-85
- BMI = weight / height squared
- Hypertension exactly when systolic is 140+ or diastolic 90+
- Diastolic is below systolic
- LDL follows the Friedewald formula (total - HDL - triglycerides / 5, at least 30)
- HbA1c follows fasting glucose (ADAG formula)
- Diabetics have a fasting glucose of 130+; others below 130
- Maximum heart rate is below 220 minus age
- The risk category follows the 10-year risk (High 20+, Moderate 7.5+)
- The 10-year risk is 0.5-60%
- HDL is 20-100

## Column dictionary

The last column is measured from the data.

### `checkups` (10,000 rows)

One row per check-up: the only table.

| Column | Type | Meaning | In this dataset |
|---|---|---|---|
| `visit_id` (PK) | VARCHAR(12) | Visit id, HC-0000001 onwards (primary key). | HC-0000001 to HC-0010000 |
| `visit_date` | DATE | Date of the check-up, 2024-01-01 to 2026-09-29. | 2024-01-01 to 2026-09-29 |
| `age` | INTEGER | Age in years, 30-85. | 30 to 85 |
| `sex` | VARCHAR(6) | Female or Male. | `Female` 50.4%, `Male` 49.6% |
| `height_cm` | NUMERIC(5,1) | Height in cm. | 141.2 to 199.6 |
| `weight_kg` | NUMERIC(5,1) | Weight in kg: BMI x height squared. | 36.1 to 166.3 |
| `bmi` | NUMERIC(4,1) | Body mass index, 16-50. | 16 to 47.3 |
| `waist_cm` | NUMERIC(5,1) | Waist in cm; follows BMI, larger for men. | 43.8 to 141.1 |
| `smoking_status` | VARCHAR(8) | Never, Former or Current. | `Never` 54.6%, `Former` 26.1%, `Current` 19.3% |
| `alcohol_drinks_per_week` | INTEGER | Drinks of alcohol per week, 0-21. | `0` 36.9%, `2` 22.4%, `5` 18.6%, `9` 12.1%, `14` 6.9%, `21` 3.1% |
| `physical_activity_min_week` | INTEGER | Minutes of physical activity per week, 0-600. | 0 to 538 |
| `diet_quality` | VARCHAR(6) | Poor, Fair or Good. | `Fair` 45.1%, `Good` 29.7%, `Poor` 25.2% |
| `sleep_hours` | NUMERIC(3,1) | Usual hours of sleep per night. | 4 to 10 |
| `family_history_heart_disease` | BOOLEAN | 1 if a close relative has had heart disease. | `0` 76.9%, `1` 23.1% |
| `diabetes` | BOOLEAN | 1 if the person has diabetes; more likely with age and a higher BMI. | `0` 91%, `1` 9% |
| `systolic_bp` | INTEGER | Systolic blood pressure in mmHg; rises with age, BMI and smoking. | 99 to 164 |
| `diastolic_bp` | INTEGER | Diastolic blood pressure in mmHg. | 61 to 108 |
| `hypertension` | BOOLEAN | 1 if systolic is 140 or more or diastolic is 90 or more. | `0` 74%, `1` 26% |
| `on_bp_medication` | BOOLEAN | 1 if the person takes blood pressure medication; mostly people with hypertension. | `0` 82.3%, `1` 17.6% |
| `resting_heart_rate` | INTEGER | Resting heart rate in beats per minute; lower with more activity, higher for smokers. | 54 to 92 |
| `total_cholesterol` | INTEGER | Total cholesterol in mg/dL; lower on statins, higher with a poor diet. | 120 to 264 |
| `hdl_cholesterol` | INTEGER | HDL ('good') cholesterol in mg/dL; higher for women and with activity, lower with BMI. | 30 to 78 |
| `triglycerides` | INTEGER | Triglycerides in mg/dL; higher with BMI and diabetes. | 50 to 284 |
| `ldl_cholesterol` | INTEGER | LDL cholesterol in mg/dL by the Friedewald formula: total - HDL - triglycerides / 5. | 30 to 207 |
| `on_statins` | BOOLEAN | 1 if the person takes statins; more common from 55. | `0` 80.4%, `1` 19.6% |
| `fasting_glucose` | INTEGER | Fasting glucose in mg/dL; 130 or more with diabetes. | 78 to 230 |
| `hba1c_pct` | NUMERIC(3,1) | HbA1c in percent, from fasting glucose by the ADAG formula. | 4.3 to 9.6 |
| `crp_mg_l` | NUMERIC(4,1) | C-reactive protein in mg/L, a marker of inflammation; higher with BMI and smoking. | 0.4 to 6.7 |
| `chest_pain_type` | VARCHAR(16) | Typical angina, Atypical angina, Non-anginal or Asymptomatic; angina is more common in higher risk groups. | `Asymptomatic` 58.8%, `Atypical angina` 17.4%, `Non-anginal` 14.8%, `Typical angina` 9.1% |
| `exercise_induced_angina` | BOOLEAN | 1 if chest pain came on during the exercise test. | `0` 88.5%, `1` 11.4% |
| `max_heart_rate` | INTEGER | Highest heart rate in the exercise test: about 220 minus age, lower with angina. | 87 to 190 |
| `st_depression` | NUMERIC(3,1) | ST depression on the exercise ECG in mm; higher in higher risk groups. | 0 to 4 |
| `ecg_result` | VARCHAR(18) | Resting ECG: Normal, ST-T abnormality or LV hypertrophy; abnormal results are more common with hypertension. | `Normal` 77.9%, `ST-T abnormality` 15.2%, `LV hypertrophy` 6.8% |
| `estimated_10y_risk_pct` | NUMERIC(4,1) | A simple 10-year risk estimate in percent from age, sex, smoking, blood pressure, cholesterol, HDL, diabetes and family history. | 0.5 to 34.8 |
| `risk_category` | VARCHAR(10) | Low (under 7.5%), Moderate (7.5-20%) or High (20% or more), from the risk estimate. | `Moderate` 67.8%, `Low` 23.6%, `High` 8.7% |
| `heart_disease` | BOOLEAN | 1 if the person has heart disease. The column to predict. | `0` 84.3%, `1` 15.7% |

## Questions to try

**Heart disease by age band and sex (pivot)**

```sql
SELECT (age / 10) * 10 AS age_from,
       ROUND(100.0 * AVG(CASE WHEN sex = 'Female' THEN heart_disease END), 1) AS female_pct,
       ROUND(100.0 * AVG(CASE WHEN sex = 'Male' THEN heart_disease END), 1) AS male_pct
FROM checkups GROUP BY age_from ORDER BY age_from;
```

**Does the risk estimate match the diagnosis?**

```sql
SELECT risk_category, COUNT(*) AS visits, ROUND(AVG(estimated_10y_risk_pct), 1) AS avg_risk_pct, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY risk_category ORDER BY avg_risk_pct;
```

**Chest pain type and heart disease**

```sql
SELECT chest_pain_type, COUNT(*) AS visits, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY chest_pain_type ORDER BY heart_disease_pct DESC;
```

Seven more are in [`questions.sql`](questions.sql). All ten run as written on the SQLite file.

## Good to know

- Not medical data and not a clinical tool: the values and the diagnosis are built from the factors above plus chance. Use the dataset to practise, never for decisions about anyone's health.
- estimated_10y_risk_pct is a simple score made for this dataset, not a published risk calculator.
- Symptoms and tests (chest pain, exercise angina, ST depression, ECG) are drawn from the risk group, so they carry the risk estimate's information as well as their own.
- Each visit is a different person: there are no repeat visits or patient ids, so nothing can be followed over time.
- BMI is drawn first and weight is calculated from it, so the two never disagree.
- Yes/no columns hold 1 and 0. Empty cells in the CSV files mean no value (NULL in the database files).
- The CSV files are UTF-8. Dates are `YYYY-MM-DD` and timestamps `YYYY-MM-DD HH:MM:SS`.

## Files

| File | What it is |
|---|---|
| `schema.sql` | The `CREATE TABLE` statements (PostgreSQL syntax) the data was generated from |
| `generation.json` | Settings of the run: seed, rows per table, options |
| `plan.json` | The full generation plan: one rule set per column |
| `checks.sql` | One query per rule above; each returns 0 on the full dataset |
| `questions.sql` | Ten practice questions with their queries |
| `sample/` | `checkups.csv` 1,000 rows |

## Re-create it

With a GenerateRealData API key, [`scripts/recreate.py`](../scripts/recreate.py) sends `plan.json`, `schema.sql` and the seed `20262121` to the API and downloads a dataset with the same tables, rules and patterns. The same seed gives the same data on every run; single values can differ from the published files, because the generator has been updated since:

```bash
python scripts/recreate.py heart-disease-risk
```

To build your own version, change the row counts or rules, or start from your own schema: [www.generaterealdata.com/industries/healthcare/](https://www.generaterealdata.com/industries/healthcare/?ref=github).

## How it was made

Fully synthetic: generated with [GenerateRealData](https://www.generaterealdata.com/industries/healthcare/?ref=github) from a database schema and a set of rules, using a fixed seed. No real person, company or transaction is in the data, and no value was edited after generation. No field was written by AI. 

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "Heart Disease Risk from Health Check-ups, GenerateRealData" with a link to https://www.generaterealdata.com.
