INSERT INTO customers (email, created_at)
SELECT
  format('customer%06s@example.com', g),
  NOW() - (random() * INTERVAL '365 days')
FROM generate_series(1, 5000) AS g;

INSERT INTO orders (customer_id, status, total_amount, created_at)
SELECT
  ((random() * 4999)::INT + 1) AS customer_id,
  (ARRAY['PENDING', 'PAID', 'SHIPPED', 'CANCELLED'])[1 + (random() * 3)::INT] AS status,
  round((random() * 500 + 20)::NUMERIC, 2) AS total_amount,
  NOW() - (random() * INTERVAL '365 days') AS created_at
FROM generate_series(1, 200000);

ANALYZE customers;
ANALYZE orders;
