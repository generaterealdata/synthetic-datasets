-- Student AI Use, Study Habits and Grades 2026: rule checks.
-- Each query counts the rows that break one rule. On the full dataset every query returns 0.
-- Written for SQLite; run them all with: python verify.py student-ai-use <database file>

-- student_id is unique
SELECT COUNT(*) - COUNT(DISTINCT student_id) FROM students;

-- undergraduates are in years 1-4, postgraduates in years 1-2
SELECT COUNT(*) FROM students WHERE (degree_level = 'Undergraduate' AND year_of_study NOT BETWEEN 1 AND 4) OR (degree_level = 'Postgraduate' AND year_of_study NOT BETWEEN 1 AND 2) OR degree_level NOT IN ('Undergraduate', 'Postgraduate');

-- age fits the year of study (undergraduates year + 17 to year + 21, postgraduates year + 21 to year + 28)
SELECT COUNT(*) FROM students WHERE (degree_level = 'Undergraduate' AND age - year_of_study NOT BETWEEN 17 AND 21) OR (degree_level = 'Postgraduate' AND age - year_of_study NOT BETWEEN 21 AND 28);

-- students who never use AI have no tool, no hours, no purpose, no AI-drafted work and no subscription
SELECT COUNT(*) FROM students WHERE ai_use_frequency = 'Never' AND (ai_tool_primary != 'None' OR ai_hours_per_week != 0 OR ai_use_purpose IS NOT NULL OR ai_generated_work_pct != 0 OR paid_ai_subscription);

-- students who use AI have a tool, hours and a purpose
SELECT COUNT(*) FROM students WHERE ai_use_frequency != 'Never' AND (ai_tool_primary = 'None' OR ai_hours_per_week <= 0 OR ai_use_purpose IS NULL);

-- AI hours fit the frequency (monthly 0.2-1, weekly 0.5-4, daily 3-12, several a day 8-25)
SELECT COUNT(*) FROM students WHERE (ai_use_frequency = 'Monthly' AND ai_hours_per_week NOT BETWEEN 0.2 AND 1) OR (ai_use_frequency = 'Weekly' AND ai_hours_per_week NOT BETWEEN 0.5 AND 4) OR (ai_use_frequency = 'Daily' AND ai_hours_per_week NOT BETWEEN 3 AND 12) OR (ai_use_frequency = 'Several times a day' AND ai_hours_per_week NOT BETWEEN 8 AND 25);

-- ai_generated_work_pct is 0-90
SELECT COUNT(*) FROM students WHERE ai_generated_work_pct NOT BETWEEN 0 AND 90;

-- an integrity flag only with AI-drafted work
SELECT COUNT(*) FROM students WHERE academic_integrity_flag AND ai_generated_work_pct = 0;

-- social media time is within screen time
SELECT COUNT(*) FROM students WHERE social_media_hours_per_day > screen_time_hours_per_day;

-- part-time work is 0 or 5-30 hours a week
SELECT COUNT(*) FROM students WHERE part_time_job_hours_per_week != 0 AND part_time_job_hours_per_week NOT BETWEEN 5 AND 30;

-- GPAs are 0-4
SELECT COUNT(*) FROM students WHERE previous_gpa NOT BETWEEN 0 AND 4 OR semester_gpa NOT BETWEEN 0 AND 4;

-- gpa_change = semester_gpa - previous_gpa
SELECT COUNT(*) FROM students WHERE ABS(gpa_change - (semester_gpa - previous_gpa)) > 0.011;

-- grade_trend follows gpa_change (Improved >= +0.15, Declined <= -0.15, else Stable)
SELECT COUNT(*) FROM students WHERE grade_trend != CASE WHEN gpa_change >= 0.15 THEN 'Improved' WHEN gpa_change <= -0.15 THEN 'Declined' ELSE 'Stable' END;

-- hours are in human ranges (study 1-45 a week, sleep 3.5-10, screen 2-16 a day)
SELECT COUNT(*) FROM students WHERE study_hours_per_week NOT BETWEEN 1 AND 45 OR sleep_hours_per_night NOT BETWEEN 3.5 AND 10 OR screen_time_hours_per_day NOT BETWEEN 2 AND 16 OR social_media_hours_per_day < 0;

-- attendance is 35-100%
SELECT COUNT(*) FROM students WHERE attendance_pct NOT BETWEEN 35 AND 100;

-- scales in range (stress 1-10, AI trust 1-5, exercise 0-7 days)
SELECT COUNT(*) FROM students WHERE stress_level NOT BETWEEN 1 AND 10 OR ai_trust_level NOT BETWEEN 1 AND 5 OR exercise_days_per_week NOT BETWEEN 0 AND 7;

-- burnout_risk is Low, Medium or High
SELECT COUNT(*) FROM students WHERE burnout_risk NOT IN ('Low', 'Medium', 'High');

-- no empty values outside ai_use_purpose
SELECT COUNT(*) FROM students WHERE country IS NULL OR gender IS NULL OR age IS NULL OR degree_level IS NULL OR year_of_study IS NULL OR field_of_study IS NULL OR university_type IS NULL OR university_ai_policy IS NULL OR part_time_job_hours_per_week IS NULL OR previous_gpa IS NULL OR ai_use_frequency IS NULL OR ai_tool_primary IS NULL OR ai_hours_per_week IS NULL OR ai_generated_work_pct IS NULL OR paid_ai_subscription IS NULL OR ai_trust_level IS NULL OR study_hours_per_week IS NULL OR attendance_pct IS NULL OR screen_time_hours_per_day IS NULL OR social_media_hours_per_day IS NULL OR sleep_hours_per_night IS NULL OR exercise_days_per_week IS NULL OR stress_level IS NULL OR academic_integrity_flag IS NULL OR semester_gpa IS NULL OR gpa_change IS NULL OR grade_trend IS NULL OR burnout_risk IS NULL;
