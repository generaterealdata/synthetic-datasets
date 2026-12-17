-- E-commerce Product Returns 2024-2025: ten practice questions.
-- Written for SQLite (ecommerce_returns.sqlite); most run unchanged on PostgreSQL.

-- 1. Return rate and the cost of returns by category
SELECT product_category, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct,
       ROUND(SUM(refund_amount)) AS refunds_usd, ROUND(SUM(return_processing_cost)) AS processing_cost_usd,
       ROUND(100.0 * SUM(return_processing_cost) / SUM(line_total), 1) AS processing_cost_pct_of_sales
FROM order_item_returns GROUP BY product_category ORDER BY return_rate_pct DESC;

-- 2. Why items come back, and how fast
SELECT return_reason, COUNT(*) AS returns,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct,
       ROUND(AVG(days_to_return), 1) AS avg_days_to_return
FROM order_item_returns WHERE is_returned = 1
GROUP BY return_reason ORDER BY returns DESC;

-- 3. Size bracketing and fit: clothing and shoes
SELECT fit_feedback, ordered_multiple_sizes, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct
FROM order_item_returns WHERE size IS NOT NULL
GROUP BY fit_feedback, ordered_multiple_sizes ORDER BY return_rate_pct DESC;

-- 4. Late deliveries: return rate by days late
SELECT MIN(days_late, 5) AS days_late, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct
FROM order_item_returns GROUP BY MIN(days_late, 5) ORDER BY 1;

-- 5. Serial returners: does past behaviour predict the next return?
SELECT CASE WHEN prior_return_rate IS NULL THEN 'new customer'
            WHEN prior_return_rate < 0.10 THEN 'a: under 10%'
            WHEN prior_return_rate < 0.25 THEN 'b: 10-25%'
            WHEN prior_return_rate < 0.40 THEN 'c: 25-40%'
            ELSE 'd: 40% or more' END AS earlier_return_rate,
       COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct
FROM order_item_returns GROUP BY 1 ORDER BY 1;

-- 6. Items and returns month by month, with the change from the month before (window function)
SELECT substr(order_date, 1, 7) AS month, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct,
       ROUND(100.0 * COUNT(*) / LAG(COUNT(*)) OVER (ORDER BY substr(order_date, 1, 7)) - 100, 1) AS items_change_pct
FROM order_item_returns GROUP BY month ORDER BY month;

-- 7. Refund types: how much money goes back
SELECT refund_type, COUNT(*) AS returns, ROUND(SUM(refund_amount)) AS refunded_usd,
       ROUND(100.0 * SUM(refund_amount) / SUM(line_total), 1) AS refunded_pct_of_value,
       ROUND(SUM(return_shipping_fee + restocking_fee)) AS fees_kept_usd
FROM order_item_returns WHERE is_returned = 1 GROUP BY refund_type ORDER BY returns DESC;

-- 8. Sale events: discount and return rate (pivot by channel)
SELECT promo_event, ROUND(AVG(discount_pct), 1) AS avg_discount_pct,
       ROUND(100.0 * AVG(CASE WHEN channel = 'Website' THEN is_returned END), 1) AS website_return_pct,
       ROUND(100.0 * AVG(CASE WHEN channel = 'Mobile app' THEN is_returned END), 1) AS app_return_pct,
       ROUND(100.0 * AVG(CASE WHEN channel = 'Marketplace' THEN is_returned END), 1) AS marketplace_return_pct
FROM order_item_returns GROUP BY promo_event ORDER BY avg_discount_pct DESC;

-- 9. The ten products returned most often (at least 10,000 sold)
SELECT product_name, product_category, COUNT(*) AS items, ROUND(100.0 * AVG(is_returned), 1) AS return_rate_pct
FROM order_item_returns GROUP BY product_name, product_category
HAVING COUNT(*) >= 10000 ORDER BY return_rate_pct DESC LIMIT 10;

-- 10. Brands ranked by return rate within each category (window function)
SELECT product_category, brand, brand_tier, return_rate_pct,
       RANK() OVER (PARTITION BY product_category ORDER BY return_rate_pct DESC) AS rank_in_category
FROM (SELECT product_category, brand, brand_tier, ROUND(100.0 * AVG(is_returned), 2) AS return_rate_pct
      FROM order_item_returns GROUP BY product_category, brand, brand_tier)
ORDER BY product_category, rank_in_category;
