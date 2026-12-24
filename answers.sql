-- Zippto Night Owl Analysis
-- Night = 00:00 to 04:00 IST
-- Since launch = 2026-09-28

-- Q1: Cleaned delivered orders
SELECT COUNT(*) AS delivered_orders
FROM cleaned_orders
WHERE status = 'DELIVERED';

-- Q2: Net GMV by city since launch
SELECT city,
       SUM(gmv - refund_amount) AS net_gmv
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
GROUP BY city
ORDER BY net_gmv DESC;

-- Q3: Night orders share %
SELECT
  COUNT(*) AS total_orders,
  SUM(CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 1 ELSE 0 END) AS night_orders,
  SUM(CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS night_share_pct
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28';

-- Q4: Average order value, night vs day
SELECT
  CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 'Night' ELSE 'Day' END AS order_type,
  AVG(gmv) AS avg_order_value
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
GROUP BY order_type;

-- Q5: On-time % night vs day
SELECT
  CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 'Night' ELSE 'Day' END AS order_type,
  AVG(CASE WHEN delivered_minutes <= promised_minutes THEN 1.0 ELSE 0 END) * 100 AS on_time_pct
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
GROUP BY order_type;

-- Q6: Contribution margin per order
SELECT
  CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 'Night' ELSE 'Day' END AS order_type,
  AVG(net_revenue - rider_cost - packaging_cost - night_store_cost_per_order) AS margin_per_order
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
GROUP BY order_type;

-- Q7: Most negative night margin by city
SELECT city,
       AVG(net_revenue - rider_cost - packaging_cost - night_store_cost_per_order) AS margin_per_order
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
  AND EXTRACT(HOUR FROM order_time_ist) < 4
GROUP BY city
ORDER BY margin_per_order ASC;

-- Q8: Night repeat rate
WITH night_customers AS (
  SELECT customer_id, COUNT(*) AS night_orders
  FROM cleaned_orders
  WHERE order_time_ist >= '2026-09-28'
    AND EXTRACT(HOUR FROM order_time_ist) < 4
  GROUP BY customer_id
)
SELECT
  COUNT(*) AS night_customers,
  SUM(CASE WHEN night_orders >= 2 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS repeat_rate_pct
FROM night_customers;

-- Q9: Refund rate night vs day
SELECT
  CASE WHEN EXTRACT(HOUR FROM order_time_ist) < 4 THEN 'Night' ELSE 'Day' END AS order_type,
  SUM(refund_amount) * 100.0 / SUM(gmv) AS refund_rate_pct
FROM cleaned_orders
WHERE order_time_ist >= '2026-09-28'
GROUP BY order_type;

-- Q10: Duplicate rows removed
SELECT COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_rows
FROM raw_orders;

-- Q11: UTC timestamp rows
SELECT COUNT(*) AS utc_rows
FROM raw_orders
WHERE source_system = 'legacy_pos';

-- Q12: Experiment lift
SELECT e.experiment_group,
       COUNT(o.order_id) * 1.0 / COUNT(DISTINCT e.customer_id) AS night_orders_per_user
FROM experiment_assignment e
LEFT JOIN cleaned_orders o
  ON e.customer_id = o.customer_id
 AND o.order_time_ist >= '2026-09-28'
 AND EXTRACT(HOUR FROM o.order_time_ist) < 4
GROUP BY e.experiment_group;
