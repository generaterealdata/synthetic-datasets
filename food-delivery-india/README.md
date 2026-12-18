# Food Delivery Orders and Delivery Times in Indian Cities

**10K food delivery orders: traffic, weather, riders and delivery minutes.**

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, AI-written text, and AI/ML training data with known truth (the true rule behind every label, the best score a model can reach, and every planted problem labelled). Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has a broad library of built-in generators for realistic test data. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

10,000 food delivery orders in 10 Indian cities, from January 2025 to September 2026. Each order has when it was placed (date, hour, weekday, festival days), where (city, tier, zone), the conditions (weather, traffic), the restaurant (cuisine, rating, preparation time), the basket (items, value and delivery fee in rupees, payment mode), the rider (age, rating, vehicle, extra drops on the way), and the result: the time promised, the actual delivery time, whether it was late and the customer's rating. One wide table that works on its own.

| | |
|---|---|
| Tables | 1 |
| Rows | 10,000 |
| Full data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/food-delivery-times-in-indian-cities): a CSV file, the same rows as an Excel workbook, and a SQLite database |
| Sample in this folder | [`sample/`](sample/), a connected slice of up to 1,000 rows per table |
| Licence | [CC BY 4.0](../LICENSE): free to use, share and adapt, with credit |
| Made with | [GenerateRealData](https://www.generaterealdata.com/industries/supply-chain-logistics/?ref=github), a synthetic data generator for every kind of data (SQL databases, NoSQL, knowledge graphs, time series, documents, and AI/ML training data with known truth), with built-in generators for realistic values and rules; fully synthetic, no real records |

## What makes it useful

- A delivery time you can learn: preparation, then the ride (distance at the vehicle's pace, slowed by traffic and weather), plus extra drops, festival crowds, the rider and chance. Trained on 2025, a gradient-boosting model explains 80% of the variation in 2026 delivery times (the app's own promise: 55%).
- Conditions matter, measured: deliveries average 38 minutes in low traffic and 52 in a jam (69% late), 41 minutes in sunshine and 50 in a storm (60% late). Each extra drop on the way adds about 7 minutes.
- Indian patterns built in: monsoon months are rainy (43% of June-September orders), orders peak at lunch and 8-9 pm, UPI pays for 59% of orders, cash on delivery is more than twice as common in tier-2 cities (30% against 12%), and festival days (Holi, Independence Day, Dussehra, Diwali, Ganesh Chaturthi) add about 11 minutes.
- Biryani takes longest to prepare (26 minutes on average) and desserts the least (9). One order in three is late, and late orders get far lower ratings (2.8 against 4.5).
- 13 rules are checked with SQL and all hold: for example, the fee is 0 from 499 rupees, and is_late compares the delivery time with the promise.

**Good for:** Regression: predict the delivery time; Classification: predict late deliveries; Exploratory analysis of delivery operations; SQL practice on one wide table; Feature engineering with time, weather and traffic.

## Tables

| Table | Rows | What it holds |
|---|---:|---|
| `deliveries` | 10,000 | One row per order: the only table. |

## Rules you can rely on

13 rules were checked on the full dataset and all 13 hold. Each rule is a query that counts the rows breaking it, and every count is 0. The queries are in [`checks.sql`](checks.sql).

- deliveries.order_id is unique
- Orders run from 2025-01-01 to 2026-09-30
- day_of_week is the weekday of order_date
- is_weekend exactly on Saturdays and Sundays
- Each city always has the same tier
- Fog only in December and January, in Delhi, Jaipur and Lucknow
- Storms only in the monsoon months, June to September
- Delivery is free from INR 499, otherwise 15 + 4 per km
- Bicycles only for trips up to 4 km
- The promise is 18 min + 4 per km + half the prep time + 3 per extra drop
- is_late exactly when the delivery took longer than promised
- A delivery takes at least the prep time plus 3 minutes
- Ratings are 1-5

## Column dictionary

The last column is measured from the data.

### `deliveries` (10,000 rows)

One row per order: the only table.

| Column | Type | Meaning | In this dataset |
|---|---|---|---|
| `order_id` (PK) | VARCHAR(12) | Order id, FD-0000001 onwards (primary key). | FD-0000001 to FD-0010000 |
| `order_date` | DATE | Date of the order, 2025-01-01 to 2026-09-29. | 2025-01-01 to 2026-09-29 |
| `order_hour` | INTEGER | Hour the order was placed, 0-23; peaks at lunch and 8-9 pm. | 0 to 23 |
| `day_of_week` | VARCHAR(10) | Monday to Sunday. | `Thursday` 14.6%, `Monday` 14.6%, `Tuesday` 14.4%, `Wednesday` 14.2%, `Friday` 14.2%, `Sunday` 14%, `Saturday` 14% |
| `is_weekend` | BOOLEAN | 1 on Saturday and Sunday. | `0` 72%, `1` 28% |
| `is_festival` | BOOLEAN | 1 on a festival day: Holi, Independence Day, Dussehra, Diwali or Ganesh Chaturthi. | `0` 98.6%, `1` 1.4% |
| `city` | VARCHAR(12) | One of 10 cities: Bengaluru, Mumbai, Delhi, Hyderabad, Chennai, Pune, Kolkata, Ahmedabad, Jaipur or Lucknow. | `Bengaluru` 17.9%, `Mumbai` 16.5%, `Delhi` 16.1%, `Hyderabad` 12.3%, `Chennai` 9.7%, `Pune` 8.8%, `Kolkata` 6.6%, `Ahmedabad` 4.8% and 2 more |
| `city_tier` | VARCHAR(8) | Metro, Tier 1 or Tier 2, fixed per city. | `Metro` 79%, `Tier 1` 13.7%, `Tier 2` 7.3% |
| `zone` | VARCHAR(10) | Central, Suburban or Outskirts part of the city; outskirts orders travel further. | `Suburban` 43.4%, `Central` 36.1%, `Outskirts` 20.6% |
| `weather` | VARCHAR(8) | Sunny, Cloudy, Rainy, Stormy, Foggy or Windy; rain in the monsoon months, fog in northern winters. | `Sunny` 43.9%, `Cloudy` 26.2%, `Rainy` 20%, `Windy` 5.1%, `Stormy` 3.8%, `Foggy` 1% |
| `traffic_level` | VARCHAR(8) | Low, Medium, High or Jam; worst at rush hours in metros. | `Medium` 38.3%, `High` 29.7%, `Low` 22.6%, `Jam` 9.5% |
| `restaurant_id` | INTEGER | A restaurant number drawn per order (not a consistent restaurant; see Good to know). | 2 to 6,000 |
| `cuisine` | VARCHAR(16) | One of 10 cuisines, from North Indian and Biryani to Desserts and Healthy. | `North Indian` 21.9%, `South Indian` 16.1%, `Chinese` 13.9%, `Biryani` 12.4%, `Pizza` 9.4%, `Street Food` 6.8%, `Burgers` 6.6%, `Desserts` 4.6% and 2 more |
| `restaurant_rating` | NUMERIC(2,1) | Restaurant rating, 2.8-4.9. | 2.8 to 4.9 |
| `items_count` | INTEGER | Number of items in the order, 1-6. | `2` 31.9%, `1` 29.9%, `3` 17.9%, `4` 11.1%, `5` 6.2%, `6` 3% |
| `order_value_inr` | INTEGER | Order value in Indian rupees; the price per item depends on the cuisine. | 51 to 2,892 |
| `delivery_fee_inr` | INTEGER | Delivery fee in rupees: 0 for orders of 499 or more, otherwise 15 plus 4 per km. | 0 to 73 |
| `payment_mode` | VARCHAR(18) | UPI, Card, Wallet or Cash on delivery; cash is more common in tier-2 cities. | `UPI` 58.8%, `Card` 14.8%, `Cash on delivery` 13.8%, `Wallet` 12.6% |
| `prep_time_min` | INTEGER | Minutes the restaurant needed; depends on the cuisine and the basket, longer on festivals and at peak hours. | 3 to 40 |
| `distance_km` | NUMERIC(4,1) | Distance from restaurant to customer in km. | 0.5 to 15 |
| `rider_id` | INTEGER | A rider number drawn per order (not a consistent rider). | 1 to 20,000 |
| `rider_age` | INTEGER | Rider's age, 18-45; most are 22-32. | 18 to 45 |
| `rider_rating` | NUMERIC(2,1) | Rider's rating, 3.0-5.0; better-rated riders are a little faster. | 3.3 to 5 |
| `vehicle_type` | VARCHAR(18) | Motorbike, Scooter, Electric scooter or Bicycle (bicycles only for short trips). | `Motorbike` 52.9%, `Scooter` 29%, `Electric scooter` 14.5%, `Bicycle` 3.6% |
| `multiple_deliveries` | INTEGER | Other orders the rider delivered on the same trip, 0-2. | `0` 68%, `1` 24.2%, `2` 7.8% |
| `promised_minutes` | INTEGER | Delivery time promised at checkout, from distance, preparation and extra drops. | 22 to 88 |
| `delivery_minutes` | INTEGER | Actual minutes from order to delivery. The column to predict. | 7 to 128 |
| `is_late` | BOOLEAN | 1 if delivery_minutes is more than promised_minutes. | `0` 66.2%, `1` 33.8% |
| `customer_rating` | INTEGER | Customer's rating 1-5; empty when none was given. Lower for late orders. | `5` 23.9%, `4` 15.9%, `3` 9.6%, `2` 4.9%, `1` 4%; 41.7% empty |

## Questions to try

**Average delivery time and share of late orders by city**

```sql
SELECT city, city_tier, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY city, city_tier ORDER BY avg_minutes DESC;
```

**How the weather slows deliveries**

```sql
SELECT weather, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY weather ORDER BY avg_minutes;
```

**Traffic level against delivery time**

```sql
SELECT traffic_level, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY traffic_level ORDER BY avg_minutes;
```

Seven more are in [`questions.sql`](questions.sql). All ten run as written on the SQLite file.

## Good to know

- Delivery times are built from the factors listed above plus chance, so a model learns exactly those; use the dataset to practise, not as evidence about a real delivery company.
- is_late compares delivery_minutes with promised_minutes, and customer_rating is lower for late orders: drop both when predicting the delivery time.
- restaurant_id and rider_id are drawn for each order on their own, not consistent restaurants or riders: the same number appears with different cuisines, ratings and vehicles. Do not build per-restaurant or per-rider features.
- Cities, zones and distances are not geographic: there are no coordinates, and the distance is drawn per order.
- Prices are approximate and the same in every city.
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
| `sample/` | `deliveries.csv` 1,000 rows |

## Re-create it

With a GenerateRealData API key, [`scripts/recreate.py`](../scripts/recreate.py) sends `plan.json`, `schema.sql` and the seed `20261616` to the API and downloads a dataset with the same tables, rules and patterns. The same seed gives the same data on every run; single values can differ from the published files, because the generator has been updated since:

```bash
python scripts/recreate.py food-delivery-india
```

To build your own version, change the row counts or rules, or start from your own schema: [www.generaterealdata.com/industries/supply-chain-logistics/](https://www.generaterealdata.com/industries/supply-chain-logistics/?ref=github).

## How it was made

Fully synthetic: generated with [GenerateRealData](https://www.generaterealdata.com/industries/supply-chain-logistics/?ref=github) from a database schema and a set of rules, using a fixed seed. No real person, company or transaction is in the data, and no value was edited after generation. No field was written by AI. 

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "Food Delivery Orders and Delivery Times in Indian Cities, GenerateRealData" with a link to https://www.generaterealdata.com.
