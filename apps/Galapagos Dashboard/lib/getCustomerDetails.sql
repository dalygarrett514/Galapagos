-- Fetch selected customer details for the row selected in table1
SELECT 
  customer_id,
  first_name,
  last_name,
  email,
  loyalty_tier,
  city,
  state,
  total_spend,
  orders_count,
  created_at
FROM galapagos_customers
WHERE ({{ !table1.selectedSourceRow?.customer_id }} OR customer_id = {{ table1.selectedSourceRow.customer_id }})
LIMIT 1;