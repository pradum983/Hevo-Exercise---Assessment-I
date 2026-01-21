SELECT
  id AS order_id,
  customer_id,
  CASE
    WHEN status = 'placed' THEN 'order_placed'
    WHEN status = 'shipped' THEN 'order_shipped'
    WHEN status = 'delivered' THEN 'order_delivered'
    WHEN status = 'cancelled' THEN 'order_cancelled'
  END AS event_type,
  CURRENT_TIMESTAMP AS event_created_at
FROM PG_ORDERS
WHERE status IS NOT NULL