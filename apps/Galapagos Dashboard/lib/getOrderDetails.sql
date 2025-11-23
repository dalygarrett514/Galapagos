-- Fetch selected order details for the row selected in table1
SELECT 
  order_id,
  order_date,
  total_amount,
  item_count,
  order_status,
  channel,
  payment_method,
  customer_id
FROM galapagos_orders
WHERE ({{ !table1.selectedSourceRow?.order_id }} OR order_id = {{ table1.selectedSourceRow.order_id }})
LIMIT 1;