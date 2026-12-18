-- Student AI Use, Study Habits and Grades 2026: ten practice questions.
-- Written for SQLite (student_ai_use.sqlite); most run unchanged on PostgreSQL.

-- 1. Semester GPA and grade trend by how students use AI
SELECT COALESCE(ai_use_purpose, '(never uses AI)') AS ai_use_purpose, COUNT(*) AS students,
       ROUND(AVG(semester_gpa), 2) AS avg_gpa, ROUND(AVG(gpa_change), 3) AS avg_gpa_change,
       ROUND(100.0 * AVG(grade_trend = 'Declined'), 1) AS declined_pct
FROM students GROUP BY 1 ORDER BY avg_gpa DESC;

-- 2. How much AI-drafted work is too much?
SELECT CASE WHEN ai_generated_work_pct = 0 THEN 'a: 0%' WHEN ai_generated_work_pct < 20 THEN 'b: 1-19%'
            WHEN ai_generated_work_pct < 40 THEN 'c: 20-39%' WHEN ai_generated_work_pct < 60 THEN 'd: 40-59%'
            ELSE 'e: 60% or more' END AS ai_drafted_work,
       COUNT(*) AS students, ROUND(AVG(semester_gpa), 2) AS avg_gpa, ROUND(AVG(stress_level), 2) AS avg_stress
FROM students GROUP BY 1 ORDER BY 1;

-- 3. Sleep and grades
SELECT CASE WHEN sleep_hours_per_night < 6 THEN 'a: under 6' WHEN sleep_hours_per_night < 7 THEN 'b: 6-7'
            WHEN sleep_hours_per_night < 8 THEN 'c: 7-8' ELSE 'd: 8 or more' END AS sleep_hours,
       COUNT(*) AS students, ROUND(AVG(semester_gpa), 2) AS avg_gpa,
       ROUND(100.0 * AVG(burnout_risk = 'High'), 1) AS high_burnout_pct
FROM students GROUP BY 1 ORDER BY 1;

-- 4. Burnout risk by stress level (pivot)
SELECT stress_level, COUNT(*) AS students,
       ROUND(100.0 * AVG(burnout_risk = 'Low'), 1) AS low_pct,
       ROUND(100.0 * AVG(burnout_risk = 'Medium'), 1) AS medium_pct,
       ROUND(100.0 * AVG(burnout_risk = 'High'), 1) AS high_pct
FROM students GROUP BY stress_level ORDER BY stress_level;

-- 5. University AI policy: use, AI-drafted work and integrity flags
SELECT university_ai_policy, COUNT(*) AS students,
       ROUND(100.0 * AVG(ai_use_frequency = 'Never'), 1) AS never_use_pct,
       ROUND(AVG(ai_generated_work_pct), 1) AS avg_ai_drafted_pct,
       ROUND(100.0 * AVG(academic_integrity_flag), 2) AS flagged_pct
FROM students GROUP BY university_ai_policy ORDER BY avg_ai_drafted_pct DESC;

-- 6. Which fields use AI most, and which tools?
SELECT field_of_study, COUNT(*) AS students,
       ROUND(100.0 * AVG(ai_use_frequency IN ('Daily', 'Several times a day')), 1) AS daily_users_pct,
       ROUND(AVG(ai_hours_per_week), 1) AS avg_ai_hours,
       ROUND(100.0 * AVG(ai_tool_primary = 'ChatGPT'), 1) AS chatgpt_pct
FROM students GROUP BY field_of_study ORDER BY daily_users_pct DESC;

-- 7. Part-time work: study time, sleep, grades and burnout
SELECT CASE WHEN part_time_job_hours_per_week = 0 THEN 'a: no job' WHEN part_time_job_hours_per_week <= 15 THEN 'b: 5-15 h'
            ELSE 'c: 16-30 h' END AS part_time_job,
       COUNT(*) AS students, ROUND(AVG(study_hours_per_week), 1) AS study_h, ROUND(AVG(sleep_hours_per_night), 2) AS sleep_h,
       ROUND(AVG(semester_gpa), 2) AS avg_gpa, ROUND(100.0 * AVG(burnout_risk = 'High'), 1) AS high_burnout_pct
FROM students GROUP BY 1 ORDER BY 1;

-- 8. AI tools: who pays and who trusts
SELECT ai_tool_primary, COUNT(*) AS students, ROUND(AVG(ai_hours_per_week), 1) AS avg_hours,
       ROUND(100.0 * AVG(paid_ai_subscription), 1) AS paid_pct, ROUND(AVG(ai_trust_level), 2) AS avg_trust
FROM students GROUP BY ai_tool_primary ORDER BY students DESC;

-- 9. Top 3 students by semester GPA in each field (window function)
SELECT field_of_study, student_id, semester_gpa, previous_gpa, ai_use_purpose, rank_in_field
FROM (SELECT *, ROW_NUMBER() OVER (PARTITION BY field_of_study ORDER BY semester_gpa DESC, student_id) AS rank_in_field
      FROM students)
WHERE rank_in_field <= 3 ORDER BY field_of_study, rank_in_field;

-- 10. Each student's GPA against the average of their field (window function)
SELECT student_id, field_of_study, semester_gpa,
       ROUND(AVG(semester_gpa) OVER (PARTITION BY field_of_study), 2) AS field_avg_gpa,
       ROUND(semester_gpa - AVG(semester_gpa) OVER (PARTITION BY field_of_study), 2) AS above_field_avg
FROM students ORDER BY above_field_avg DESC LIMIT 20;
