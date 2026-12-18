-- Food Delivery Orders and Delivery Times in Indian Cities: ten practice questions.
-- Written for SQLite (food_delivery_india.sqlite); most run unchanged on PostgreSQL.

-- 1. Average delivery time and share of late orders by city
SELECT city, city_tier, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY city, city_tier ORDER BY avg_minutes DESC;

-- 2. How the weather slows deliveries
SELECT weather, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY weather ORDER BY avg_minutes;

-- 3. Traffic level against delivery time
SELECT traffic_level, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes, ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY traffic_level ORDER BY avg_minutes;

-- 4. Orders by hour of the day
SELECT order_hour, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes
FROM deliveries GROUP BY order_hour ORDER BY order_hour;

-- 5. Preparation time and basket by cuisine
SELECT cuisine, COUNT(*) AS orders, ROUND(AVG(prep_time_min), 1) AS prep_min, ROUND(AVG(order_value_inr)) AS avg_value_inr
FROM deliveries GROUP BY cuisine ORDER BY prep_min DESC;

-- 6. Festival days against normal days
SELECT is_festival, COUNT(*) AS orders, ROUND(AVG(prep_time_min), 1) AS prep_min, ROUND(AVG(delivery_minutes), 1) AS avg_minutes,
       ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY is_festival;

-- 7. Delivery time by distance, in bands of two km
SELECT (CAST(distance_km AS INTEGER) / 2) * 2 AS distance_from_km, COUNT(*) AS orders, ROUND(AVG(delivery_minutes), 1) AS avg_minutes,
       ROUND(100.0 * AVG(is_late), 1) AS late_pct
FROM deliveries GROUP BY 1 ORDER BY 1;

-- 8. What being late does to the rating
SELECT is_late, ROUND(AVG(customer_rating), 2) AS avg_rating, ROUND(100.0 * AVG(customer_rating IS NULL), 1) AS no_rating_pct,
       ROUND(100.0 * AVG(customer_rating <= 2), 1) AS rated_1_or_2_pct
FROM deliveries GROUP BY is_late;

-- 9. Payment mode by city tier (pivot)
SELECT city_tier,
       ROUND(100.0 * AVG(payment_mode = 'UPI'), 1) AS upi_pct, ROUND(100.0 * AVG(payment_mode = 'Card'), 1) AS card_pct,
       ROUND(100.0 * AVG(payment_mode = 'Wallet'), 1) AS wallet_pct, ROUND(100.0 * AVG(payment_mode = 'Cash on delivery'), 1) AS cash_pct
FROM deliveries GROUP BY city_tier;

-- 10. Month by month: orders, rain and delivery time
SELECT substr(order_date, 1, 7) AS month, COUNT(*) AS orders, ROUND(100.0 * AVG(weather IN ('Rainy', 'Stormy')), 1) AS rain_pct,
       ROUND(AVG(delivery_minutes), 1) AS avg_minutes
FROM deliveries GROUP BY month ORDER BY month;
