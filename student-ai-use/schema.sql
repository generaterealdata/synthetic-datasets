-- Student AI Use, Study Habits and Grades 2026
-- Schema used to generate this dataset with GenerateRealData (https://www.generaterealdata.com).
-- PostgreSQL syntax; structure only.

CREATE TABLE students (
    student_id                    VARCHAR(9)   PRIMARY KEY,
    country                       VARCHAR(16)  NOT NULL,
    gender                        VARCHAR(20)  NOT NULL,
    age                           INTEGER      NOT NULL,
    degree_level                  VARCHAR(14)  NOT NULL,
    year_of_study                 INTEGER      NOT NULL,
    field_of_study                VARCHAR(24)  NOT NULL,
    university_type               VARCHAR(8)   NOT NULL,
    university_ai_policy          VARCHAR(24)  NOT NULL,
    part_time_job_hours_per_week  INTEGER      NOT NULL,
    previous_gpa                  NUMERIC(3,2) NOT NULL,
    ai_use_frequency              VARCHAR(20)  NOT NULL,
    ai_tool_primary               VARCHAR(18)  NOT NULL,
    ai_hours_per_week             NUMERIC(4,1) NOT NULL,
    ai_use_purpose                VARCHAR(24),
    ai_generated_work_pct         INTEGER      NOT NULL,
    paid_ai_subscription          BOOLEAN      NOT NULL,
    ai_trust_level                INTEGER      NOT NULL,
    study_hours_per_week          NUMERIC(4,1) NOT NULL,
    attendance_pct                NUMERIC(4,1) NOT NULL,
    screen_time_hours_per_day     NUMERIC(4,1) NOT NULL,
    social_media_hours_per_day    NUMERIC(3,1) NOT NULL,
    sleep_hours_per_night         NUMERIC(3,1) NOT NULL,
    exercise_days_per_week        INTEGER      NOT NULL,
    stress_level                  INTEGER      NOT NULL,
    academic_integrity_flag       BOOLEAN      NOT NULL,
    semester_gpa                  NUMERIC(3,2) NOT NULL,
    gpa_change                    NUMERIC(4,2) NOT NULL,
    grade_trend                   VARCHAR(10)  NOT NULL,
    burnout_risk                  VARCHAR(8)   NOT NULL
);
