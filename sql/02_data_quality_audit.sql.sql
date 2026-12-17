USE olist_db;

-- 1. Check duplicate order_ids
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT order_id) AS unique_orders
FROM olist_orders_dataset;

-- 2. Missing delivery dates on 'delivered' orders
SELECT COUNT(*) AS delivered_missing_date
FROM olist_orders_dataset
WHERE order_status = 'delivered' AND (order_delivered_customer_date IS NULL OR order_delivered_customer_date = '');

-- 3. Order-to-Payment reconciliation (canceled/unavailable orders with collected payments)
SELECT o.order_status,
       COUNT(DISTINCT o.order_id) AS order_count,
       ROUND(SUM(p.payment_value), 2) AS total_paid
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
WHERE o.order_status IN ('canceled', 'unavailable')
GROUP BY o.order_status;
