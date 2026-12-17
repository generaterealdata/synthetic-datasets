# E-commerce Product Returns 2024-2025

**5M online items with return reasons, refunds and the cost of every return.**

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, AI-written text, and AI/ML training data with known truth (the true rule behind every label, the best score a model can reach, and every planted problem labelled). Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has a broad library of built-in generators for realistic test data. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

5,000,000 items bought from a US online store in 2024 and 2025, each with its whole return story. Every row is one item: when it was ordered (date, sale event), how (website, app or marketplace, device, payment, shipping), who bought it (segment, age group, gender, state, tenure, earlier orders and their own past return rate), what it was (category, product, brand and tier, rating, size and fit), the money (list price, discount, unit price, quantity, line total) and the delivery (promised days, days late). Then what happened: returned or kept, and for returns the reason, days to return, request date, return method, item condition, refund type, fees, refund and what the return cost the store. One wide table that works on its own; all brands and products are fictional.

| | |
|---|---|
| Tables | 1 |
| Rows | 5,000,000 |
| Full data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/ecommerce-product-returns-5m-items): CSV files and a SQLite database |
| Sample in this folder | [`sample/`](sample/), a connected slice of up to 1,000 rows per table |
| Licence | [CC BY 4.0](../LICENSE): free to use, share and adapt, with credit |
| Made with | [GenerateRealData](https://www.generaterealdata.com/industries/retail-ecommerce/?ref=github), a synthetic data generator for every kind of data (SQL databases, NoSQL, knowledge graphs, time series, documents, and AI/ML training data with known truth), with built-in generators for realistic values and rules; fully synthetic, no real records |

## What makes it useful

- Returns you can predict: 19.5% of items come back, from 7% of books and 8% of beauty products to 30% of shoes and 34% of women's clothing. A gradient-boosting model reaches ROC AUC 0.755 on held-out rows: learnable, not trivial.
- Size drives most returns: 70% of returns are clothing and shoes. An item bought in two sizes comes back 74% of the time, and one that runs small or large 36% (27% when true to size). Too small, too large and ordered multiple sizes are 38% of all return reasons.
- The usual suspects are all there: 3+ days late 28% returned (18% on time), customers who returned 40% or more before 41% (12% under 10%), buy-now-pay-later 23%, gifts 24%, Black Friday to Cyber Monday 24%, deep discounts 25%, free return shipping 23% against 14% when the customer pays.
- The cost of returns, row by row: $93.8M refunded and $29.3M spent handling returns on $708.7M of sales. Refunds are 71% full, 16% exchanges, 12% store credit and 2% partial (for items the customer damaged); open-box electronics carry a 15% restocking fee. Electronics cost the most to handle ($13.0M), women's clothing the most per dollar sold (7.5% of sales).
- The money adds up on every row: unit price = list price minus the discount, line total = unit price x quantity, a full refund = line total minus fees, and the return request date = order date + delivery days + days to return. 38 rules are checked with SQL on all 5 million rows and all hold.

**Good for:** Classification: predict which items will be returned; Multi-class: predict the return reason; Returns cost and refund analysis by category, reason and channel; SQL practice at scale: 5 million rows, group by, window functions, pivots; Teaching data leakage (the return columns and customer_rating give the answer away); Testing data pipelines and dashboards with a large, realistic table.

## Tables

| Table | Rows | What it holds |
|---|---:|---|
| `order_item_returns` | 5,000,000 | One row per item bought online, with its return story: the only table. |

## Rules you can rely on

38 rules were checked on the full dataset and all 38 hold. Each rule is a query that counts the rows breaking it, and every count is 0. The queries are in [`checks.sql`](checks.sql).

- item_id is unique
- unit_price = list_price less the discount
- line_total = unit_price x quantity
- discount_pct is 0-70
- order_year and order_month match order_date
- Orders dated 2024-01-01 to 2025-12-31
- 'Black Friday - Cyber Monday' is set exactly on those days
- 'No event' rows fall outside every sale period
- Actual delivery = promised + days late
- delivered_late exactly when days_late > 0
- New customers have no history
- Other customers have a history
- prior_return_rate between 0 and 1
- Size and fit only on clothing and shoes
- Shoe sizes on shoes, letter sizes on clothing
- Multiple sizes only for clothing/shoes in orders of 2+
- product_name = brand + type
- Each brand sells one category
- Each brand has one tier
- Loyalty members always have free return shipping
- Returned items have every return field
- Kept items have no return field
- Return date = order date + delivery + days to return
- Returns requested by 2026-02-28
- Multiple-size returns are size reasons or changed mind
- Size reasons only on clothing and shoes
- Unwanted gift only on gift orders
- An exchange refunds 0
- Store credit refunds the line total
- Full refund = line total - fees (never below 0)
- Partial refund between 30% and 70%
- Refund never above the line total or below 0
- No return shipping fee with free returns
- No return shipping fee when the store was at fault
- Restocking fee only on open-box electronics
- Partial refund only for customer-damaged items
- Every return costs the store at least the 4.00 handling
- customer_rating 1-5 or empty

## Column dictionary

The last column is measured from the data.

### `order_item_returns` (5,000,000 rows)

One row per item bought online, with its return story: the only table.

| Column | Type | Meaning | In this dataset |
|---|---|---|---|
| `item_id` (PK) | VARCHAR(12) | Item id, RI-00000001 to RI-05000000 (primary key). | RI-00000001 to RI-05000000 |
| `order_date` | DATE | Date of the order, 2024-01-01 to 2025-12-31; busiest in November and December. | 2024-01-01 to 2025-12-30 |
| `order_year` | INTEGER | Year of the order date: 2024 or 2025. | `2025` 52.9%, `2024` 47.1% |
| `order_month` | INTEGER | Month of the order date, 1-12. | `11` 20%, `12` 17.2%, `7` 8.1%, `8` 6.5%, `10` 6.3%, `9` 6.3%, `5` 6.1%, `1` 6.1% and 4 more |
| `promo_event` | VARCHAR(28) | Sale running on the order date: Black Friday - Cyber Monday, Holiday Season, Summer Sale, After-Christmas Sale or No event. | `No event` 59.5%, `Holiday Season` 27.1%, `Black Friday - Cyber Monday` 7.6%, `Summer Sale` 3.4%, `After-Christmas Sale` 2.4% |
| `channel` | VARCHAR(12) | Website, Mobile app or Marketplace. | `Website` 48%, `Mobile app` 40%, `Marketplace` 12% |
| `device` | VARCHAR(8) | Mobile, Desktop or Tablet. | `Mobile` 61.5%, `Desktop` 31.2%, `Tablet` 7.4% |
| `customer_segment` | VARCHAR(16) | New, Returning or Loyalty member. | `Returning` 54%, `Loyalty member` 24%, `New` 22% |
| `customer_age_group` | VARCHAR(8) | 18-24, 25-34, 35-44, 45-54, 55-64 or 65+. | `25-34` 27%, `35-44` 23%, `45-54` 17%, `18-24` 15%, `55-64` 11%, `65+` 7% |
| `customer_gender` | VARCHAR(10) | Female, Male or Not stated; follows the category (mostly women for women's clothing). | `Female` 54.8%, `Male` 42.5%, `Not stated` 2.7% |
| `customer_state` | VARCHAR(30) | US state (or District of Columbia) of the customer; follows population. | 51 different values, e.g. `Alabama`, `Florida` |
| `customer_tenure_months` | INTEGER | Months as a customer: 0 for new customers, up to 96 for returning and 120 for loyalty members. | 0 to 120 |
| `prior_orders` | INTEGER | Earlier orders by the customer: 0 for new customers, up to 150. | 0 to 150 |
| `prior_return_rate` | NUMERIC(4,2) | Share of the customer's earlier items they returned, 0-0.9; about 10% are serial returners (0.3 or more). Empty for new customers. | 0 to 0.84; 22% empty |
| `product_category` | VARCHAR(24) | One of 10 categories, from Clothing - Women and Electronics to Books. | `Clothing - Women` 20%, `Electronics` 14%, `Clothing - Men` 13%, `Home & Kitchen` 12%, `Shoes` 12%, `Beauty & Personal Care` 8%, `Sports & Outdoors` 6%, `Accessories` 6% and 2 more |
| `product_type` | VARCHAR(24) | One of 56 product types, for example Dress, Sneakers, Laptop, Air Fryer. | 56 different values, e.g. `Cycling Helmet`, `Sweater` |
| `brand` | VARCHAR(20) | One of 30 fictional brands, three per category. | 30 different values, e.g. `Fieldcraft`, `Marlowe` |
| `brand_tier` | VARCHAR(8) | Budget, Mid or Premium; each brand has one tier. | `Budget` 40%, `Mid` 40%, `Premium` 20% |
| `product_name` | VARCHAR(48) | Fictional brand plus product type, for example 'Marlowe Dress'. | 174 different values, e.g. `Fieldcraft Cycling Helmet`, `Marlowe Sweater` |
| `product_rating` | NUMERIC(2,1) | Average star rating of the product, 3.4-5.0; items rated under 3.8 are returned more. | 3.4 to 5 |
| `product_review_count` | INTEGER | Number of reviews of the product, 0-8,000. | 0 to 8,000 |
| `size` | VARCHAR(4) | Size bought: XS-XXL for clothing, US 5-13 for shoes; empty for other categories. | `M` 9.9%, `L` 7.9%, `S` 6.6%, `XL` 4.3%, `XS` 2.3%, `XXL` 2%, `9` 1.9%, `10` 1.9% and 7 more; 55% empty |
| `fit_feedback` | VARCHAR(16) | What other buyers say about the fit: True to size, Runs small or Runs large; clothing and shoes only. | `True to size` 27.9%, `Runs small` 9.9%, `Runs large` 7.2%; 55% empty |
| `list_price` | NUMERIC(10,2) | Regular price in US dollars, within a typical range for the product type; ends in .99. | 6.99 to 2,698.99 |
| `discount_pct` | INTEGER | Discount in percent, 0-54; deepest from Black Friday to Cyber Monday (37% on average), 0 on a third of items. | 0 to 54 |
| `unit_price` | NUMERIC(10,2) | Price paid per item: list_price minus the discount, rounded to cents. | 3.63 to 2,698.99 |
| `quantity` | INTEGER | Units of this item, 1-5; one unit in 86% of rows. | `1` 85.7%, `2` 10.5%, `3` 2.2%, `4` 1.1%, `5` 0.5% |
| `line_total` | NUMERIC(12,2) | unit_price x quantity. | 3.7 to 13,489.95 |
| `items_in_order` | INTEGER | Number of items in the order this item came in, 1-8. | `1` 38%, `2` 26%, `3` 15%, `4` 9%, `5` 6%, `6` 3%, `7` 2%, `8` 1% |
| `ordered_multiple_sizes` | BOOLEAN | 1 if the customer bought the same clothing or shoe item in more than one size (size bracketing). | `0` 97%, `1` 3% |
| `gift_order` | BOOLEAN | 1 if the order was a gift; about a quarter of holiday orders. | `0` 87.1%, `1` 12.9% |
| `payment_method` | VARCHAR(20) | Credit card, Debit card, PayPal, Apple Pay, Buy now, pay later or Gift card; pay-later is more common on items of $200 or more. | `Credit card` 37.7%, `Debit card` 17.4%, `PayPal` 15.8%, `Apple Pay` 12.2%, `Buy now, pay later` 10.9%, `Gift card` 6% |
| `shipping_method` | VARCHAR(16) | Standard, Two-day, Express or Store pickup; loyalty members mostly get two-day shipping. | `Standard` 53.1%, `Two-day` 20%, `Express` 14.1%, `Store pickup` 12.8% |
| `promised_delivery_days` | INTEGER | Days promised at checkout: 4-7 standard, 2 two-day, 1-2 express and store pickup. | `2` 33.5%, `6` 17.7%, `5` 17.7%, `1` 13.4%, `4` 8.8%, `7` 8.8% |
| `days_late` | INTEGER | Days the delivery came after the promise; 0 on time. Late deliveries are twice as common in the holiday season. | `0` 73.2%, `1` 10.1%, `2` 9.2%, `5` 2.1%, `4` 2.1%, `6` 1.6%, `3` 1.2%, `7` 0.6% |
| `actual_delivery_days` | INTEGER | promised_delivery_days + days_late. | `2` 26.2%, `6` 16.1%, `5` 14.1%, `7` 10.8%, `1` 10.5%, `4` 9.4%, `3` 4.3%, `8` 3.6% and 6 more |
| `delivered_late` | BOOLEAN | 1 if days_late > 0. | `0` 73.2%, `1` 26.8% |
| `free_return_shipping` | BOOLEAN | 1 if returns were free for this item: always for loyalty members, mostly for clothing and shoes. | `1` 65.3%, `0` 34.7% |
| `is_returned` | BOOLEAN | 1 if the item was returned. The column to predict. | `0` 80.5%, `1` 19.5% |
| `return_reason` | VARCHAR(24) | Why it was returned, one of 12 reasons (Too small, Changed mind, Too large, Not as described, ...); empty if kept. | `Too small` 3.2%, `Changed mind` 3.2%, `Too large` 2.8%, `Not as described` 2.2%, `Quality not as expected` 2%, `Damaged or defective` 1.5%, `Arrived too late` 1.4%, `Ordered multiple sizes` 1.3% and 4 more; 80.5% empty |
| `days_to_return` | INTEGER | Days from delivery to the return request, 1-40; about 4 for damaged, wrong or late items, 25 for unwanted gifts. Empty if kept. | 1 to 40; 80.5% empty |
| `return_request_date` | DATE | order_date + actual_delivery_days + days_to_return; empty if kept. | 2024-01-03 to 2026-02-12; 80.5% empty |
| `return_method` | VARCHAR(16) | Mail-in, Drop-off point, In store or Courier pickup; empty if kept. | `Mail-in` 9.3%, `Drop-off point` 5.6%, `In store` 3.6%, `Courier pickup` 1%; 80.5% empty |
| `item_condition` | VARCHAR(12) | Condition of the returned item: Resellable, Open box or Damaged; empty if kept. | `Resellable` 13.5%, `Open box` 3.7%, `Damaged` 2.3%; 80.5% empty |
| `refund_type` | VARCHAR(16) | Full refund, Exchange, Store credit or Partial refund (items the customer damaged); empty if kept. | `Full refund` 13.8%, `Exchange` 3.1%, `Store credit` 2.3%, `Partial refund` 0.3%; 80.5% empty |
| `return_shipping_fee` | NUMERIC(6,2) | 7.99 when the customer mailed the item back without free returns and the store was not at fault, else 0; empty if kept. | `0` 18.1%, `7.99` 1.4%; 80.5% empty |
| `restocking_fee` | NUMERIC(8,2) | 15% of line_total on open-box electronics returned for a change of mind, else 0; empty if kept. | 0 to 1,497.59; 80.5% empty |
| `refund_amount` | NUMERIC(12,2) | Money given back: line_total minus fees for a full refund, line_total as store credit, 30-70% for a partial refund, 0 for an exchange; empty if kept. | 0 to 12,454.95; 80.5% empty |
| `return_processing_cost` | NUMERIC(10,2) | Estimated cost of the return to the store: return label, $4.00 handling and value lost on open-box or damaged items; empty if kept. | 4 to 8,205.3; 80.5% empty |
| `customer_rating` | INTEGER | Rating 1-5 the customer gave the item; empty when none was left. Much lower for returned items. | `5` 11.9%, `4` 8.5%, `3` 5.1%, `2` 4%, `1` 3.4%; 67.1% empty |

## Questions to try

**Return rate and the cost of returns by category**

```sql
SELECT product_category, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct,
       ROUND(SUM(refund_amount)) AS refunds_usd, ROUND(SUM(return_processing_cost)) AS processing_cost_usd,
       ROUND(100.0 * SUM(return_processing_cost) / SUM(line_total), 1) AS processing_cost_pct_of_sales
FROM order_item_returns GROUP BY product_category ORDER BY return_rate_pct DESC;
```

**Why items come back, and how fast**

```sql
SELECT return_reason, COUNT(*) AS returns,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct,
       ROUND(AVG(days_to_return), 1) AS avg_days_to_return
FROM order_item_returns WHERE is_returned = 1
GROUP BY return_reason ORDER BY returns DESC;
```

**Size bracketing and fit: clothing and shoes**

```sql
SELECT fit_feedback, ordered_multiple_sizes, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct
FROM order_item_returns WHERE size IS NOT NULL
GROUP BY fit_feedback, ordered_multiple_sizes ORDER BY return_rate_pct DESC;
```

Seven more are in [`questions.sql`](questions.sql). All ten run as written on the SQLite file.

## Good to know

- Returns are built from the factors listed above plus chance, so a model learns exactly those; use the dataset to practise analysis and modelling, not as evidence about a real retailer.
- The ten return columns (return_reason to return_processing_cost) are filled exactly for returned items, and customer_rating is lower for them (2.25 against 4.17 on average): all give is_returned away, so drop them when predicting returns.
- Each row is one item with its customer's details drawn for that row; there are no customer or order ids, and items_in_order is the size of the order the item came in, not a link to other rows.
- Data as of the end of February 2026: every return window has closed (the last request is dated 2026-02-12).
- Product names are a fictional brand plus a product type (30 brands, three per category; 56 product types, where Jeans and Jacket appear in both clothing categories). List prices end in .99; premium brands cost more.
- return_processing_cost is an estimate of the store's cost: a return label for mailed or collected items, $4.00 handling, and the value lost on items that can no longer be sold as new (25% for open box, 70% for damaged).
- size and fit_feedback are filled for clothing and shoes only: letter sizes XS-XXL for clothing, US sizes 5-13 for shoes. prior_return_rate is empty for new customers. State follows population, so California, Texas and Florida lead.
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
| `sample/` | `order_item_returns.csv` 1,000 rows |

## Re-create it

The dataset was made in 10 requests of 500,000 rows, all with this plan and each with its own seed (listed in [`generation.json`](generation.json)). With a GenerateRealData API key, [`scripts/recreate.py`](../scripts/recreate.py) sends `plan.json` and `schema.sql` to the API and makes one such part, 500,000 rows that follow the same rules and shares. Single values can differ from the published files, because the generator has been updated since:

```bash
python scripts/recreate.py ecommerce-returns
```

To build your own version, change the row counts or rules, or start from your own schema: [www.generaterealdata.com/industries/retail-ecommerce/](https://www.generaterealdata.com/industries/retail-ecommerce/?ref=github).

## How it was made

Fully synthetic: generated with [GenerateRealData](https://www.generaterealdata.com/industries/retail-ecommerce/?ref=github) from a database schema and a set of rules, using a fixed seed. No real person, company or transaction is in the data, and no value was edited after generation. No field was written by AI. 

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "E-commerce Product Returns 2024-2025, GenerateRealData" with a link to https://www.generaterealdata.com.
