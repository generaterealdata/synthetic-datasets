-- Heart Disease Risk from Health Check-ups: ten practice questions.
-- Written for SQLite (heart_disease_risk.sqlite); most run unchanged on PostgreSQL.

-- 1. Heart disease by age band and sex (pivot)
SELECT (age / 10) * 10 AS age_from,
       ROUND(100.0 * AVG(CASE WHEN sex = 'Female' THEN heart_disease END), 1) AS female_pct,
       ROUND(100.0 * AVG(CASE WHEN sex = 'Male' THEN heart_disease END), 1) AS male_pct
FROM checkups GROUP BY age_from ORDER BY age_from;

-- 2. Does the risk estimate match the diagnosis?
SELECT risk_category, COUNT(*) AS visits, ROUND(AVG(estimated_10y_risk_pct), 1) AS avg_risk_pct, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY risk_category ORDER BY avg_risk_pct;

-- 3. Chest pain type and heart disease
SELECT chest_pain_type, COUNT(*) AS visits, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY chest_pain_type ORDER BY heart_disease_pct DESC;

-- 4. Smoking: blood pressure, CRP and heart disease
SELECT smoking_status, COUNT(*) AS visits, ROUND(AVG(systolic_bp), 1) AS systolic, ROUND(AVG(crp_mg_l), 2) AS crp,
       ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY smoking_status ORDER BY heart_disease_pct DESC;

-- 5. Hypertension and blood pressure medication
SELECT hypertension, COUNT(*) AS visits, ROUND(100.0 * AVG(on_bp_medication), 1) AS on_medication_pct,
       ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY hypertension;

-- 6. Cholesterol with and without statins
SELECT on_statins, COUNT(*) AS visits, ROUND(AVG(total_cholesterol), 1) AS total, ROUND(AVG(ldl_cholesterol), 1) AS ldl,
       ROUND(AVG(hdl_cholesterol), 1) AS hdl
FROM checkups GROUP BY on_statins;

-- 7. Diabetes: glucose, HbA1c and heart disease
SELECT diabetes, COUNT(*) AS visits, ROUND(AVG(fasting_glucose)) AS glucose, ROUND(AVG(hba1c_pct), 2) AS hba1c,
       ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY diabetes;

-- 8. ST depression on the exercise ECG
SELECT CAST(st_depression AS INTEGER) AS st_from_mm, COUNT(*) AS visits, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY st_from_mm ORDER BY st_from_mm;

-- 9. Heart disease by BMI category
SELECT CASE WHEN bmi < 18.5 THEN '1 underweight' WHEN bmi < 25 THEN '2 normal' WHEN bmi < 30 THEN '3 overweight' ELSE '4 obese' END AS bmi_category,
       COUNT(*) AS visits, ROUND(100.0 * AVG(diabetes), 1) AS diabetes_pct, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM checkups GROUP BY bmi_category ORDER BY bmi_category;

-- 10. The share with heart disease in each risk decile (window function)
SELECT decile, COUNT(*) AS visits, ROUND(MIN(estimated_10y_risk_pct), 1) AS risk_from, ROUND(100.0 * AVG(heart_disease), 1) AS heart_disease_pct
FROM (SELECT estimated_10y_risk_pct, heart_disease, NTILE(10) OVER (ORDER BY estimated_10y_risk_pct) AS decile FROM checkups)
GROUP BY decile ORDER BY decile;
