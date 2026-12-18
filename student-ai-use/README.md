# Student AI Use, Study Habits and Grades 2026

**10,000 university students: AI tool use, sleep, stress, GPA and burnout risk.**

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, AI-written text, and AI/ML training data with known truth (the true rule behind every label, the best score a model can reach, and every planted problem labelled). Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has a broad library of built-in generators for realistic test data. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

10,000 university students in the 2025-26 academic year, one row each. Who they are (country, gender, age, degree level, year and field of study, public or private university and its AI policy, part-time job hours), how they use AI tools (how often, which tool, what for, hours a week, how much of their submitted work AI drafted, paid plan, how much they trust it), their habits (study hours, attendance, screen time, social media, sleep, exercise) and what came of it: stress, an academic-integrity flag, this semester's GPA against last semester's, and burnout risk. One CSV (plus Excel and SQLite copies), ready for EDA, visualisation, regression and classification.

| | |
|---|---|
| Tables | 1 |
| Rows | 10,000 |
| Full data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/student-ai-use-study-habits-and-grades): a CSV file, the same rows as an Excel workbook, and a SQLite database |
| Sample in this folder | [`sample/`](sample/), a connected slice of up to 1,000 rows per table |
| Licence | [CC BY 4.0](../LICENSE): free to use, share and adapt, with credit |
| Made with | [GenerateRealData](https://www.generaterealdata.com/industries/education/?ref=github), a synthetic data generator for every kind of data (SQL databases, NoSQL, knowledge graphs, time series, documents, and AI/ML training data with known truth), with built-in generators for realistic values and rules; fully synthetic, no real records |

## What makes it useful

- AI cuts both ways: how a student uses it matters more than whether they do. Semester GPA is 3.12 for students who use AI to explain concepts and 3.15 for exam preparation, but 2.83 for writing assignments. It falls from 3.14 when none of the submitted work is AI-drafted to 2.55 when 60% or more is.
- Grades moved this semester: 39% of students improved by 0.15 or more, 32% declined and 29% stayed stable. Students who never use AI gained 0.13 on average, those who use it to learn gained 0.08, and those who use it to write, brainstorm or translate lost 0.11 (45% of them declined).
- Sleep and work show up in the grades: under 6 hours of sleep 2.81 against 3.16 at 7-8 hours; no part-time job 3.17 against 2.72 at 16-30 hours a week.
- Burnout you can predict: the share at high risk rises from 2-7% at stress levels 1-5 to 72% at 10, and is 47% for students sleeping under 6 hours (15% for the rest). A gradient-boosting model reaches 60% accuracy against 39% for the most common class (macro ROC AUC 0.78), and the known rule behind the label is right 62% of the time: you can measure how close a model gets to the best possible.
- Policy matters: where AI is banned, 19% of students never use it (about 7% elsewhere) and AI drafts 8% of the work on average (23% where it is allowed). Integrity flags are 0.9% of AI users where AI is allowed, 3.5-3.9% where it is banned or restricted.
- Every row is consistent: students who never use AI have no tool, hours, purpose or AI-drafted work; AI hours fit the frequency; social media time is part of screen time; ages fit the degree and year; gpa_change = semester_gpa - previous_gpa. 18 rules are checked with SQL on every row and all hold.

**Good for:** Regression: predict semester GPA (R2 about 0.78 with all columns, under 0.4 from last semester's GPA alone); Classification: predict burnout risk (Low, Medium, High) or grade trend; EDA and visualisation: AI use, sleep, screen time, stress and grades; Teaching: confounding (AI purpose, field and policy are linked) and data leakage; SQL practice on one clean table: group by, CASE buckets, window functions.

## Tables

| Table | Rows | What it holds |
|---|---:|---|
| `students` | 10,000 | One row per university student: the only table. |

## Rules you can rely on

18 rules were checked on the full dataset and all 18 hold. Each rule is a query that counts the rows breaking it, and every count is 0. The queries are in [`checks.sql`](checks.sql).

- student_id is unique
- Undergraduates are in years 1-4, postgraduates in years 1-2
- Age fits the year of study (undergraduates year + 17 to year + 21, postgraduates year + 21 to year + 28)
- Students who never use AI have no tool, no hours, no purpose, no AI-drafted work and no subscription
- Students who use AI have a tool, hours and a purpose
- AI hours fit the frequency (monthly 0.2-1, weekly 0.5-4, daily 3-12, several a day 8-25)
- ai_generated_work_pct is 0-90
- An integrity flag only with AI-drafted work
- Social media time is within screen time
- Part-time work is 0 or 5-30 hours a week
- GPAs are 0-4
- gpa_change = semester_gpa - previous_gpa
- grade_trend follows gpa_change (Improved >= +0.15, Declined <= -0.15, else Stable)
- Hours are in human ranges (study 1-45 a week, sleep 3.5-10, screen 2-16 a day)
- Attendance is 35-100%
- Scales in range (stress 1-10, AI trust 1-5, exercise 0-7 days)
- burnout_risk is Low, Medium or High
- No empty values outside ai_use_purpose

## Column dictionary

The last column is measured from the data.

### `students` (10,000 rows)

One row per university student: the only table.

| Column | Type | Meaning | In this dataset |
|---|---|---|---|
| `student_id` (PK) | VARCHAR(9) | Student id, STU-00001 to STU-10000 (primary key). | STU-00001 to STU-10000 |
| `country` | VARCHAR(16) | Country of the university: one of 11, led by the United States, India and the United Kingdom. | `United States` 21.5%, `India` 20.6%, `United Kingdom` 10.1%, `Nigeria` 7.3%, `Canada` 6.6%, `Germany` 6.5%, `Philippines` 6%, `Australia` 5.8% and 3 more |
| `gender` | VARCHAR(20) | Female, Male, Non-binary or Prefer not to say. | `Female` 51.9%, `Male` 44.2%, `Non-binary` 2.2%, `Prefer not to say` 1.8% |
| `age` | INTEGER | Age in years, 18-30; fits the degree level and year of study. | `20` 19%, `19` 18.6%, `21` 18.6%, `18` 14.6%, `22` 10%, `23` 7.2%, `24` 4.3%, `25` 1.9% and 5 more |
| `degree_level` | VARCHAR(14) | Undergraduate (82%) or Postgraduate (18%). | `Undergraduate` 82.1%, `Postgraduate` 17.9% |
| `year_of_study` | INTEGER | 1-4 for undergraduates, 1-2 for postgraduates. | `1` 33.5%, `2` 28.7%, `3` 19.4%, `4` 18.4% |
| `field_of_study` | VARCHAR(24) | One of 10 fields, from Computer Science and Engineering to Law and Education. | `Computer Science` 16.3%, `Business & Economics` 15.1%, `Engineering` 14.5%, `Medicine & Health` 11.1%, `Social Sciences` 9.8%, `Natural Sciences` 9.6%, `Arts & Humanities` 9.1%, `Mathematics` 5% and 2 more |
| `university_type` | VARCHAR(8) | Public or Private. | `Public` 68%, `Private` 32% |
| `university_ai_policy` | VARCHAR(24) | The university's rule on AI tools: Allowed, Allowed with disclosure, Restricted or Banned. | `Allowed with disclosure` 41.8%, `Restricted` 26.4%, `Allowed` 21.6%, `Banned` 10.2% |
| `part_time_job_hours_per_week` | INTEGER | Hours of paid work a week: 0 for about half the students, else 5-30. | 0 to 30 |
| `previous_gpa` | NUMERIC(3,2) | Last semester's GPA, 0-4 scale (about 3.0 on average). | 1.81 to 4 |
| `ai_use_frequency` | VARCHAR(20) | How often the student uses AI tools: Never, Monthly, Weekly, Daily or Several times a day. | `Weekly` 32.4%, `Daily` 31.3%, `Monthly` 14%, `Several times a day` 14%, `Never` 8.2% |
| `ai_tool_primary` | VARCHAR(18) | Main AI tool: ChatGPT, Gemini, Microsoft Copilot, Claude, DeepSeek or Perplexity; None for students who never use AI. | `ChatGPT` 47.9%, `Gemini` 13.7%, `Microsoft Copilot` 9.2%, `None` 8.2%, `Claude` 8%, `DeepSeek` 7.2%, `Perplexity` 5.8% |
| `ai_hours_per_week` | NUMERIC(4,1) | Hours a week spent with AI tools; fits the frequency (0 for Never, up to 25 for several times a day). | 0 to 25 |
| `ai_use_purpose` | VARCHAR(24) | Main use of AI: Explaining concepts, Writing assignments, Research & summaries, Exam preparation, Coding help, Brainstorming or Translation & grammar. Empty for students who never use AI. | `Explaining concepts` 21.3%, `Writing assignments` 17.8%, `Research & summaries` 15.2%, `Exam preparation` 14.1%, `Coding help` 12.2%, `Brainstorming` 6.4%, `Translation & grammar` 4.9%; 8.2% empty |
| `ai_generated_work_pct` | INTEGER | Share of the student's submitted work drafted by AI, 0-90%; highest for writing assignments and where AI is allowed. | 0 to 80 |
| `paid_ai_subscription` | BOOLEAN | 1 if the student pays for an AI plan; 44% of those using AI several times a day. | `0` 81.3%, `1` 18.7% |
| `ai_trust_level` | INTEGER | How much the student trusts AI answers, 1 (not at all) to 5 (fully). | `3` 37.6%, `4` 27.8%, `2` 17.9%, `5` 9%, `1` 7.7% |
| `study_hours_per_week` | NUMERIC(4,1) | Hours of self-study a week, 1-45; most in medicine and law, fewer with a part-time job. | 1 to 38.3 |
| `attendance_pct` | NUMERIC(4,1) | Share of classes attended, 35-100%. | 47.7 to 100 |
| `screen_time_hours_per_day` | NUMERIC(4,1) | Total screen time a day in hours, 2-16. | 2 to 13.8 |
| `social_media_hours_per_day` | NUMERIC(3,1) | Hours a day on social media: part of screen_time_hours_per_day (about 40% of it). | 0.1 to 9.5 |
| `sleep_hours_per_night` | NUMERIC(3,1) | Average sleep a night in hours, 3.5-10; less with more social media and work. | 3.5 to 9.4 |
| `exercise_days_per_week` | INTEGER | Days a week with exercise, 0-7. | `0` 18.2%, `2` 17.9%, `3` 17.6%, `1` 15.7%, `4` 12.8%, `5` 8.6%, `6` 5.1%, `7` 4.2% |
| `stress_level` | INTEGER | Self-rated stress, 1 (low) to 10 (high). | `6` 21.4%, `5` 18.8%, `7` 17%, `4` 13.9%, `8` 11.2%, `3` 6.5%, `9` 5.4%, `10` 2.7% and 2 more |
| `academic_integrity_flag` | BOOLEAN | 1 if the student was flagged for undisclosed AI use this semester; only students with AI-drafted work, most often where AI is banned or restricted. | `0` 97.4%, `1` 2.6% |
| `semester_gpa` | NUMERIC(3,2) | This semester's GPA, 0-4 scale. The main column to predict. | 1.04 to 4 |
| `gpa_change` | NUMERIC(4,2) | semester_gpa - previous_gpa. | -1.42 to 1.3 |
| `grade_trend` | VARCHAR(10) | Improved (gpa_change of +0.15 or more), Declined (-0.15 or less) or Stable. | `Improved` 39%, `Declined` 32%, `Stable` 29% |
| `burnout_risk` | VARCHAR(8) | Low, Medium or High. The second column to predict. | `Low` 39.3%, `Medium` 38.1%, `High` 22.6% |

## Questions to try

**Semester GPA and grade trend by how students use AI**

```sql
SELECT COALESCE(ai_use_purpose, '(never uses AI)') AS ai_use_purpose, COUNT(*) AS students,
       ROUND(AVG(semester_gpa), 2) AS avg_gpa, ROUND(AVG(gpa_change), 3) AS avg_gpa_change,
       ROUND(100.0 * AVG(grade_trend = 'Declined'), 1) AS declined_pct
FROM students GROUP BY 1 ORDER BY avg_gpa DESC;
```

**How much AI-drafted work is too much?**

```sql
SELECT CASE WHEN ai_generated_work_pct = 0 THEN 'a: 0%' WHEN ai_generated_work_pct < 20 THEN 'b: 1-19%'
            WHEN ai_generated_work_pct < 40 THEN 'c: 20-39%' WHEN ai_generated_work_pct < 60 THEN 'd: 40-59%'
            ELSE 'e: 60% or more' END AS ai_drafted_work,
       COUNT(*) AS students, ROUND(AVG(semester_gpa), 2) AS avg_gpa, ROUND(AVG(stress_level), 2) AS avg_stress
FROM students GROUP BY 1 ORDER BY 1;
```

**Sleep and grades**

```sql
SELECT CASE WHEN sleep_hours_per_night < 6 THEN 'a: under 6' WHEN sleep_hours_per_night < 7 THEN 'b: 6-7'
            WHEN sleep_hours_per_night < 8 THEN 'c: 7-8' ELSE 'd: 8 or more' END AS sleep_hours,
       COUNT(*) AS students, ROUND(AVG(semester_gpa), 2) AS avg_gpa,
       ROUND(100.0 * AVG(burnout_risk = 'High'), 1) AS high_burnout_pct
FROM students GROUP BY 1 ORDER BY 1;
```

Seven more are in [`questions.sql`](questions.sql). All ten run as written on the SQLite file.

## Good to know

- Fully synthetic: the grades and burnout labels are built from the columns described here plus chance, so a model learns exactly those links. Use it to practise analysis, visualisation and modelling, not as evidence about real students or about AI.
- gpa_change and grade_trend are computed from semester_gpa: drop them when predicting the GPA (and drop the GPA when predicting the trend).
- burnout_risk is drawn from a band of a hidden score (stress, short sleep, long work hours, little exercise), so students with the same score can get different labels, as in a real survey answer.
- Students who never use AI (8.2%) have ai_tool_primary 'None', 0 hours and 0% AI-drafted work, and an empty ai_use_purpose: the one column with empty values.
- Countries follow a mix weighted to large English-speaking student populations (United States 22%, India 21%, United Kingdom 10%); the values carry no country-specific grading scale (every GPA is on a 0-4 scale).
- Each row is one student at one point in time; there are no repeated measures or course-level grades.
- Yes/no columns hold 1 and 0. Empty cells in the CSV files mean no value (NULL in the database files).
- The CSV files are UTF-8.

## Files

| File | What it is |
|---|---|
| `schema.sql` | The `CREATE TABLE` statements (PostgreSQL syntax) the data was generated from |
| `generation.json` | Settings of the run: seed, rows per table, options |
| `plan.json` | The full generation plan: one rule set per column |
| `checks.sql` | One query per rule above; each returns 0 on the full dataset |
| `questions.sql` | Ten practice questions with their queries |
| `sample/` | `students.csv` 1,000 rows |

## Re-create it

With a GenerateRealData API key, [`scripts/recreate.py`](../scripts/recreate.py) sends `plan.json`, `schema.sql` and the seed `20261218` to the API and downloads a dataset with the same tables, rules and patterns. The same seed gives the same data on every run; single values can differ from the published files, because the generator has been updated since:

```bash
python scripts/recreate.py student-ai-use
```

To build your own version, change the row counts or rules, or start from your own schema: [www.generaterealdata.com/industries/education/](https://www.generaterealdata.com/industries/education/?ref=github).

## How it was made

Fully synthetic: generated with [GenerateRealData](https://www.generaterealdata.com/industries/education/?ref=github) from a database schema and a set of rules, using a fixed seed. No real person, company or transaction is in the data, and no value was edited after generation. No field was written by AI. 

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "Student AI Use, Study Habits and Grades 2026, GenerateRealData" with a link to https://www.generaterealdata.com.
