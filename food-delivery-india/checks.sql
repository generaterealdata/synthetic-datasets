-- Food Delivery Orders and Delivery Times in Indian Cities: rule checks.
-- Each query counts the rows that break one rule. On the full dataset every query returns 0.
-- Written for SQLite; run them all with: python verify.py food-delivery-india <database file>

-- deliveries.order_id is unique
SELECT COUNT(*) - COUNT(DISTINCT order_id) FROM deliveries;

-- orders run from 2025-01-01 to 2026-09-30
SELECT COUNT(*) FROM deliveries WHERE order_date < '2025-01-01' OR order_date > '2026-09-30';

-- day_of_week is the weekday of order_date
SELECT COUNT(*) FROM deliveries WHERE day_of_week <> CASE CAST(strftime('%w', order_date) AS INTEGER) WHEN 0 THEN 'Sunday' WHEN 1 THEN 'Monday' WHEN 2 THEN 'Tuesday' WHEN 3 THEN 'Wednesday' WHEN 4 THEN 'Thursday' WHEN 5 THEN 'Friday' ELSE 'Saturday' END;

-- is_weekend exactly on Saturdays and Sundays
SELECT COUNT(*) FROM deliveries WHERE is_weekend <> (day_of_week IN ('Saturday', 'Sunday'));

-- each city always has the same tier
SELECT COUNT(*) FROM (SELECT city FROM deliveries GROUP BY city HAVING COUNT(DISTINCT city_tier) > 1);

-- fog only in December and January, in Delhi, Jaipur and Lucknow
SELECT COUNT(*) FROM deliveries WHERE weather = 'Foggy' AND (substr(order_date, 6, 2) NOT IN ('12', '01') OR city NOT IN ('Delhi', 'Jaipur', 'Lucknow'));

-- storms only in the monsoon months, June to September
SELECT COUNT(*) FROM deliveries WHERE weather = 'Stormy' AND substr(order_date, 6, 2) NOT IN ('06', '07', '08', '09');

-- delivery is free from INR 499, otherwise 15 + 4 per km
SELECT COUNT(*) FROM deliveries WHERE (order_value_inr >= 499 AND delivery_fee_inr <> 0) OR (order_value_inr < 499 AND ABS(delivery_fee_inr - (15 + 4 * distance_km)) > 0.51);

-- bicycles only for trips up to 4 km
SELECT COUNT(*) FROM deliveries WHERE vehicle_type = 'Bicycle' AND distance_km > 4;

-- the promise is 18 min + 4 per km + half the prep time + 3 per extra drop
SELECT COUNT(*) FROM deliveries WHERE ABS(promised_minutes - (18 + 4 * distance_km + 0.5 * prep_time_min + 3 * multiple_deliveries)) > 0.51;

-- is_late exactly when the delivery took longer than promised
SELECT COUNT(*) FROM deliveries WHERE is_late <> (delivery_minutes > promised_minutes);

-- a delivery takes at least the prep time plus 3 minutes
SELECT COUNT(*) FROM deliveries WHERE delivery_minutes < prep_time_min + 3;

-- ratings are 1-5
SELECT COUNT(*) FROM deliveries WHERE customer_rating NOT BETWEEN 1 AND 5 OR restaurant_rating NOT BETWEEN 1 AND 5 OR rider_rating NOT BETWEEN 1 AND 5;
