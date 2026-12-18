-- Heart Disease Risk from Health Check-ups: rule checks.
-- Each query counts the rows that break one rule. On the full dataset every query returns 0.
-- Written for SQLite; run them all with: python verify.py heart-disease-risk <database file>

-- checkups.visit_id is unique
SELECT COUNT(*) - COUNT(DISTINCT visit_id) FROM checkups;

-- ages are 30-85
SELECT COUNT(*) FROM checkups WHERE age NOT BETWEEN 30 AND 85;

-- BMI = weight / height squared
SELECT COUNT(*) FROM checkups WHERE ABS(bmi - weight_kg / ((height_cm / 100.0) * (height_cm / 100.0))) > 0.11;

-- hypertension exactly when systolic is 140+ or diastolic 90+
SELECT COUNT(*) FROM checkups WHERE hypertension <> (systolic_bp >= 140 OR diastolic_bp >= 90);

-- diastolic is below systolic
SELECT COUNT(*) FROM checkups WHERE diastolic_bp >= systolic_bp;

-- LDL follows the Friedewald formula (total - HDL - triglycerides / 5, at least 30)
SELECT COUNT(*) FROM checkups WHERE ABS(ldl_cholesterol - MAX(30, total_cholesterol - hdl_cholesterol - triglycerides / 5.0)) > 0.51;

-- HbA1c follows fasting glucose (ADAG formula)
SELECT COUNT(*) FROM checkups WHERE ABS(hba1c_pct - (fasting_glucose + 46.7) / 28.7) > 0.051;

-- diabetics have a fasting glucose of 130+; others below 130
SELECT COUNT(*) FROM checkups WHERE (diabetes = 1) <> (fasting_glucose >= 130);

-- maximum heart rate is below 220 minus age
SELECT COUNT(*) FROM checkups WHERE max_heart_rate > 220 - age;

-- the risk category follows the 10-year risk (High 20+, Moderate 7.5+)
SELECT COUNT(*) FROM checkups WHERE risk_category <> CASE WHEN estimated_10y_risk_pct >= 20 THEN 'High' WHEN estimated_10y_risk_pct >= 7.5 THEN 'Moderate' ELSE 'Low' END;

-- the 10-year risk is 0.5-60%
SELECT COUNT(*) FROM checkups WHERE estimated_10y_risk_pct NOT BETWEEN 0.5 AND 60;

-- HDL is 20-100
SELECT COUNT(*) FROM checkups WHERE hdl_cholesterol NOT BETWEEN 20 AND 100;
