
-- Query refunds with optional date filter and multiselect status filter.
SELECT *
FROM galapagos_refunds
WHERE
  ({{ !date1.value }} OR refund_date = {{ date1.value || null }})
  AND ({{ !multiselect1.value || multiselect1.value.length === 0 }} OR status = ANY ({{ multiselect1.value }}))