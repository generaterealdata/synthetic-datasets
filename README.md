# Synthetic datasets

**19 free, realistic, fully synthetic databases (10.2 million rows) for SQL practice, software testing, analytics and teaching.** Each one is a set of related tables whose keys match, totals add up and dates are in order, and each comes with the queries that prove it: 482 rule checks in all, and every one returns 0 broken rows.

No real person, company or transaction appears in any file, so the data can be used and shared without privacy approval. Licence: [CC BY 4.0](LICENSE).

| Dataset | Tables | Rows | Good for | Full data |
|---|---:|---:|---|---|
| [Synthetic E-commerce Database](ecommerce/) | 7 | 499,385 | SQL practice, shop and billing test data, BI dashboards | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-ecommerce-database) |
| [Dirty E-commerce Data for Cleaning Practice](dirty-ecommerce/) | 4 | 250,000 | Data-cleaning practice with an answer key | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/dirty-ecommerce-data-for-cleaning-practice) |
| [Synthetic Bank Card Transactions with Fraud Labels](bank-card-fraud/) | 5 | 500,000 | Fraud detection on imbalanced, labelled data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-card-transactions-fraud-labels) |
| [Synthetic SaaS Subscriptions and Churn](saas-subscriptions/) | 6 | 249,113 | MRR, churn and cohort analysis | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-saas-subscriptions-churn) |
| [Synthetic Web Analytics Funnel Events](web-funnel-events/) | 4 | 425,918 | Funnel, path and conversion analysis | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-web-analytics-funnel-events) |
| [Synthetic Hospital Records (No Real Patients)](hospital-records/) | 6 | 300,000 | Healthcare analytics and software testing without privacy risk | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-hospital-records) |
| [App Users with Edge Cases for QA Testing](app-users-edge-cases/) | 5 | 200,000 | QA seed data: Unicode, injection strings, soft deletes | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/app-users-edge-cases-qa-testing) |
| [Synthetic HR, Workforce and Attrition](hr-workforce-attrition/) | 6 | 155,186 | People analytics: headcount, pay bands, turnover | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-hr-workforce-attrition) |
| [Synthetic Smart Meter Readings (15-Minute Intervals)](smart-meter-readings/) | 3 | 500,000 | Time-series analysis of 15-minute energy readings | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-smart-meter-readings) |
| [Synthetic Auto Insurance Policies and Claims](auto-insurance-claims/) | 5 | 192,843 | Claims analytics: frequency, severity, reserves | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-auto-insurance-claims) |
| [Synthetic Fleet GPS Tracking](fleet-gps-tracking/) | 4 | 404,052 | Trajectory analysis, geofencing, telematics testing | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/synthetic-fleet-gps-tracking) |
| [500K AI Jobs & Salaries Dataset (2024-2026)](ai-job-market-salaries/) | 3 | 510,000 | Salary prediction and AI hiring analysis on one wide table | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/500k-ai-jobs-and-salaries-dataset) |
| [Black Friday and Cyber Week Sales 2023-2025](black-friday-sales/) | 1 | 408,000 | Holiday sales analysis and return prediction | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/black-friday-and-cyber-week-sales) |
| [Student Performance and Lifestyle](student-performance/) | 1 | 102,000 | Exam score prediction and teaching statistics | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/student-performance-and-lifestyle) |
| [Screen Time, Sleep and Mental Health](screen-time-wellbeing/) | 2 | 474,300 | Sleep, stress and screen-time analysis on daily logs | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/screen-time-sleep-and-mental-health) |
| [Food Delivery Orders and Delivery Times in Indian Cities](food-delivery-india/) | 1 | 10,000 | Delivery time prediction for Indian cities | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/food-delivery-times-in-indian-cities) |
| [Heart Disease Risk from Health Check-ups](heart-disease-risk/) | 1 | 10,000 | Heart disease classification from check-ups | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/heart-disease-risk-from-health-checkups) |
| [E-commerce Product Returns 2024-2025](ecommerce-returns/) | 1 | 5,000,000 | Return prediction, returns cost and refund analysis at 5M rows | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/ecommerce-product-returns-5m-items) |
| [Student AI Use, Study Habits and Grades 2026](student-ai-use/) | 1 | 10,000 | Does AI use help or hurt grades? GPA and burnout prediction | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/student-ai-use-study-habits-and-grades) |

## NoSQL and knowledge graph datasets

The same engine also makes document databases and knowledge graphs. Each comes ready to load, with proof queries that run inside the database and all return 0.

| Dataset | Database | Shape | Size | Good for | Full data |
|---|---|---|---|---|---|
| [Food Delivery NoSQL Database (MongoDB)](food-delivery-nosql/) | MongoDB (+ JSON Lines) | 6 collections | 512,550 documents | MongoDB practice, nested JSON, document-to-table ETL | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/food-delivery-nosql-database-mongodb) |
| [Bank Fraud & AML Knowledge Graph (Neo4j)](banking-knowledge-graph/) | Neo4j (+ CSV) | 10 labels, 14 relationship types | 539,361 nodes, 2,066,637 relationships | Cypher, graph analytics, fraud and AML features | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/banking-payments-knowledge-graph-neo4j) |

## ML benchmark datasets

Controlled tabular benchmarks with known latent probabilities, answer keys and per-row ground truth flags for label noise, MNAR missingness, concept drift, leakage, shortcuts and label bias.

| Dataset | Versions | Size | Target | Good for | Full data |
|---|---|---|---|---|---|
| [Customer Churn Benchmark with Known Ground Truth](churn-benchmark-known-truth/) | 7 (`clean`, `label_noise`, `missing_mnar`, `drift`, `leakage`, `shortcut`, `biased_labels`) | 700,000 rows (100,000 per version) | `churned` | Model benchmarking, leakage/shortcut auditing, drift and fairness tests | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/customer-churn-benchmark-known-truth) |

## Document datasets

PDF documents with exact ground truth: the true value of every field and where each one is printed on the page.

| Dataset | What is inside | Ground truth | Good for | Full data |
|---|---|---|---|---|
| [Scanned Invoices OCR Dataset with Ground Truth](invoices-ocr-scanned/) | 1,000 invoices, each as a scan and a clean twin (PDF + 200 dpi page images) | Answers per field and line item, box coordinates for every printed value | OCR benchmarks, invoice field extraction, table extraction, document AI | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/scanned-invoices-ocr-ground-truth) |

## What is in each folder

| File | What it is |
|---|---|
| `README.md` | The data card: the story, a table diagram, the rules that hold, every column explained with measured values, and what to keep in mind |
| `sample/` | A connected slice of up to 1,000 rows per table as CSV, so joins work on the sample too |
| `schema.sql` | The `CREATE TABLE` statements |
| `checks.sql` | One query per rule; each counts the rows breaking the rule and returns 0 |
| `questions.sql` | Ten practice questions with their queries |
| `generation.json`, `plan.json` | The settings, seed and full generation plan, to make the dataset again |

The full data of each dataset (CSV files and a SQLite database) is on its Kaggle page, linked in the table above.

The NoSQL and knowledge graph folders hold a sample of every collection or node and relationship file, the database's setup (MongoDB validators, Neo4j constraints), `proof_queries` and `questions` for that database, the design and the generation settings; each README lists them.

The document folders hold sample documents (scanned and clean), the pictures from the data card and the generation settings; each README lists them.

## Quick start

Download the SQLite file from a dataset's Kaggle page and query it. Nothing to install beyond Python:

```python
import sqlite3

con = sqlite3.connect("ecommerce.sqlite")
for row in con.execute("""
    SELECT substr(order_date, 1, 7) AS month, COUNT(*) AS orders, ROUND(SUM(total_amount), 2) AS revenue
    FROM orders WHERE status <> 'cancelled' GROUP BY month ORDER BY month LIMIT 5"""):
    print(row)
```

Or load the CSV files with pandas, or run the `.sql` script in PostgreSQL with `psql -d your_database -f ecommerce.sql`.

## Check the data yourself

Every claim in a data card is a query. Run them all on a downloaded file:

```bash
python verify.py ecommerce path/to/ecommerce.sqlite
```

It prints one line per rule and ends with a line such as `48 of 48 rules hold.`

For the NoSQL and knowledge graph datasets, run `proof_queries.js` with mongosh or `proof_queries.cypher` with cypher-shell after loading the data; every query prints 0.

## How the data is made

The datasets are generated with [GenerateRealData](https://www.generaterealdata.com), a synthetic data generator for every kind of data (SQL databases, NoSQL, knowledge graphs, time series, documents, and AI/ML training data with known truth), with built-in generators for realistic values and rules, from a database schema plus rules in plain terms (for example: a payment equals its order total; a cancelled order has no shipment). Each run uses a fixed seed, and the same seed gives the same data on every run: [`scripts/recreate.py`](scripts/recreate.py) makes any of the SQL datasets above again through the [API](https://www.generaterealdata.com/docs/api/) (for the 5-million-row returns dataset, one part of 500,000 rows at a time). Single values can differ from the published files, because the generator has been updated since. No value is edited after generation, and no field is written by AI.

Each data card also has a *Good to know* section listing what the dataset does not model. Read it before drawing conclusions: these are teaching and testing datasets, not samples of a real population.

Need a different schema, more rows or your own rules? Generate your own at [generaterealdata.com](https://www.generaterealdata.com). Code examples for the API are in the [API examples repository](https://github.com/generaterealdata/api-examples).

## Licence and credit

The data and documentation are licensed under [CC BY 4.0](LICENSE): use them for anything, including commercial work, and credit "GenerateRealData" with a link to https://www.generaterealdata.com. The scripts are also available under the MIT licence.

Found a problem in a dataset? Please open an issue.
