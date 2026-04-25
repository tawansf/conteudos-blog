CREATE INDEX IF NOT EXISTS idx_orders_status_created_at ON orders (status, created_at);
ANALYZE orders;

EXPLAIN ANALYZE
SELECT
  date_trunc('day', created_at) AS order_day,
  COUNT(*) AS total_orders,
  SUM(total_amount) AS total_revenue
FROM orders
WHERE status = 'PAID'
  AND created_at >= date_trunc('day', NOW()) - INTERVAL '30 days'
  AND created_at < date_trunc('day', NOW()) + INTERVAL '1 day'
GROUP BY order_day
ORDER BY order_day;
