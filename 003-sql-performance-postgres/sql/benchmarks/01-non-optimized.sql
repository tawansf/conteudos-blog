EXPLAIN ANALYZE
SELECT
  date_trunc('day', created_at) AS order_day,
  COUNT(*) AS total_orders,
  SUM(total_amount) AS total_revenue
FROM orders
WHERE status = 'PAID'
  AND created_at::date BETWEEN CURRENT_DATE - INTERVAL '30 days' AND CURRENT_DATE
GROUP BY order_day
ORDER BY order_day;
