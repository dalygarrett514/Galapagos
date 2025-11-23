-- Refund metrics for selected customer: total refunds, refunded orders count vs total orders_count
WITH params AS (
  SELECT 
    {{ table1.selectedSourceRow.customer_id }} AS customer_id,
    {{ table1.selectedSourceRow.order_id }} AS order_id
),
refunds AS (
  SELECT
    COUNT(*) AS total_refunds,
    COUNT(DISTINCT order_id) AS refunded_orders_distinct
  FROM galapagos_refunds r
  WHERE r.customer_id = (SELECT customer_id FROM params)
)
SELECT 
  r.total_refunds,
  r.refunded_orders_distinct,
  c.orders_count AS total_orders
FROM refunds r
LEFT JOIN galapagos_customers c ON c.customer_id = (SELECT customer_id FROM params)
LIMIT 1;