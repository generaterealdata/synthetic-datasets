-- E-commerce Product Returns 2024-2025: rule checks.
-- Each query counts the rows that break one rule. On the full dataset every query returns 0.
-- Written for SQLite; run them all with: python verify.py ecommerce-returns <database file>

-- item_id is unique
SELECT COUNT(*) - COUNT(DISTINCT item_id) FROM order_item_returns;

-- unit_price = list_price less the discount
SELECT COUNT(*) FROM order_item_returns WHERE ABS(unit_price - ROUND(list_price * (100 - discount_pct) / 100.0, 2)) > 0.011;

-- line_total = unit_price x quantity
SELECT COUNT(*) FROM order_item_returns WHERE ABS(line_total - ROUND(unit_price * quantity, 2)) > 0.011;

-- discount_pct is 0-70
SELECT COUNT(*) FROM order_item_returns WHERE discount_pct < 0 OR discount_pct > 70;

-- order_year and order_month match order_date
SELECT COUNT(*) FROM order_item_returns WHERE order_year != CAST(substr(order_date, 1, 4) AS INTEGER) OR order_month != CAST(substr(order_date, 6, 2) AS INTEGER);

-- orders dated 2024-01-01 to 2025-12-31
SELECT COUNT(*) FROM order_item_returns WHERE order_date < '2024-01-01' OR order_date > '2025-12-31';

-- 'Black Friday - Cyber Monday' is set exactly on those days
SELECT COUNT(*) FROM order_item_returns WHERE (promo_event = 'Black Friday - Cyber Monday') != ((order_date BETWEEN '2024-11-28' AND '2024-12-02') OR (order_date BETWEEN '2025-11-27' AND '2025-12-01'));

-- 'No event' rows fall outside every sale period
SELECT COUNT(*) FROM order_item_returns WHERE promo_event = 'No event' AND (substr(order_date, 6, 5) BETWEEN '11-01' AND '12-31' OR substr(order_date, 6, 5) BETWEEN '07-08' AND '07-14');

-- actual delivery = promised + days late
SELECT COUNT(*) FROM order_item_returns WHERE actual_delivery_days != promised_delivery_days + days_late;

-- delivered_late exactly when days_late > 0
SELECT COUNT(*) FROM order_item_returns WHERE delivered_late != (days_late > 0);

-- new customers have no history
SELECT COUNT(*) FROM order_item_returns WHERE customer_segment = 'New' AND (customer_tenure_months != 0 OR prior_orders != 0 OR prior_return_rate IS NOT NULL);

-- other customers have a history
SELECT COUNT(*) FROM order_item_returns WHERE customer_segment != 'New' AND (prior_orders < 1 OR prior_return_rate IS NULL);

-- prior_return_rate between 0 and 1
SELECT COUNT(*) FROM order_item_returns WHERE prior_return_rate < 0 OR prior_return_rate > 1;

-- size and fit only on clothing and shoes
SELECT COUNT(*) FROM order_item_returns WHERE (product_category IN ('Clothing - Women', 'Clothing - Men', 'Shoes')) != (size IS NOT NULL) OR (product_category IN ('Clothing - Women', 'Clothing - Men', 'Shoes')) != (fit_feedback IS NOT NULL);

-- shoe sizes on shoes, letter sizes on clothing
SELECT COUNT(*) FROM order_item_returns WHERE (product_category = 'Shoes' AND size NOT GLOB '[0-9]*') OR (product_category LIKE 'Clothing%' AND size GLOB '[0-9]*');

-- multiple sizes only for clothing/shoes in orders of 2+
SELECT COUNT(*) FROM order_item_returns WHERE ordered_multiple_sizes AND (product_category NOT IN ('Clothing - Women', 'Clothing - Men', 'Shoes') OR items_in_order < 2);

-- product_name = brand + type
SELECT COUNT(*) FROM order_item_returns WHERE product_name != brand || ' ' || product_type;

-- each brand sells one category
SELECT COUNT(*) FROM (SELECT brand FROM order_item_returns GROUP BY brand HAVING COUNT(DISTINCT product_category) > 1);

-- each brand has one tier
SELECT COUNT(*) FROM (SELECT brand FROM order_item_returns GROUP BY brand HAVING COUNT(DISTINCT brand_tier) > 1);

-- loyalty members always have free return shipping
SELECT COUNT(*) FROM order_item_returns WHERE customer_segment = 'Loyalty member' AND NOT free_return_shipping;

-- returned items have every return field
SELECT COUNT(*) FROM order_item_returns WHERE is_returned AND (return_reason IS NULL OR days_to_return IS NULL OR return_request_date IS NULL OR return_method IS NULL OR item_condition IS NULL OR refund_type IS NULL OR return_shipping_fee IS NULL OR restocking_fee IS NULL OR refund_amount IS NULL OR return_processing_cost IS NULL);

-- kept items have no return field
SELECT COUNT(*) FROM order_item_returns WHERE NOT is_returned AND (return_reason IS NOT NULL OR days_to_return IS NOT NULL OR return_request_date IS NOT NULL OR return_method IS NOT NULL OR item_condition IS NOT NULL OR refund_type IS NOT NULL OR return_shipping_fee IS NOT NULL OR restocking_fee IS NOT NULL OR refund_amount IS NOT NULL OR return_processing_cost IS NOT NULL);

-- return date = order date + delivery + days to return
SELECT COUNT(*) FROM order_item_returns WHERE is_returned AND return_request_date != date(order_date, '+' || (actual_delivery_days + days_to_return) || ' days');

-- returns requested by 2026-02-28
SELECT COUNT(*) FROM order_item_returns WHERE return_request_date > '2026-02-28';

-- multiple-size returns are size reasons or changed mind
SELECT COUNT(*) FROM order_item_returns WHERE is_returned AND ordered_multiple_sizes AND return_reason NOT IN ('Ordered multiple sizes', 'Too small', 'Too large', 'Changed mind');

-- size reasons only on clothing and shoes
SELECT COUNT(*) FROM order_item_returns WHERE return_reason IN ('Too small', 'Too large', 'Ordered multiple sizes') AND product_category NOT IN ('Clothing - Women', 'Clothing - Men', 'Shoes');

-- unwanted gift only on gift orders
SELECT COUNT(*) FROM order_item_returns WHERE return_reason = 'Unwanted gift' AND NOT gift_order;

-- an exchange refunds 0
SELECT COUNT(*) FROM order_item_returns WHERE refund_type = 'Exchange' AND refund_amount != 0;

-- store credit refunds the line total
SELECT COUNT(*) FROM order_item_returns WHERE refund_type = 'Store credit' AND ABS(refund_amount - line_total) > 0.011;

-- full refund = line total - fees (never below 0)
SELECT COUNT(*) FROM order_item_returns WHERE refund_type = 'Full refund' AND ABS(refund_amount - MAX(0, line_total - return_shipping_fee - restocking_fee)) > 0.011;

-- partial refund between 30% and 70%
SELECT COUNT(*) FROM order_item_returns WHERE refund_type = 'Partial refund' AND (refund_amount < 0.3 * line_total - 0.011 OR refund_amount > 0.7 * line_total + 0.011);

-- refund never above the line total or below 0
SELECT COUNT(*) FROM order_item_returns WHERE refund_amount < 0 OR refund_amount > line_total + 0.001;

-- no return shipping fee with free returns
SELECT COUNT(*) FROM order_item_returns WHERE free_return_shipping AND return_shipping_fee > 0;

-- no return shipping fee when the store was at fault
SELECT COUNT(*) FROM order_item_returns WHERE return_shipping_fee > 0 AND return_reason IN ('Damaged or defective', 'Wrong item sent', 'Arrived too late', 'Not as described');

-- restocking fee only on open-box electronics
SELECT COUNT(*) FROM order_item_returns WHERE restocking_fee > 0 AND NOT (product_category = 'Electronics' AND item_condition = 'Open box');

-- partial refund only for customer-damaged items
SELECT COUNT(*) FROM order_item_returns WHERE refund_type = 'Partial refund' AND (item_condition != 'Damaged' OR return_reason IN ('Damaged or defective', 'Wrong item sent', 'Arrived too late', 'Not as described'));

-- every return costs the store at least the 4.00 handling
SELECT COUNT(*) FROM order_item_returns WHERE is_returned AND return_processing_cost < 4;

-- customer_rating 1-5 or empty
SELECT COUNT(*) FROM order_item_returns WHERE customer_rating IS NOT NULL AND customer_rating NOT BETWEEN 1 AND 5;
