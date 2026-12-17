USE olist_db;

CREATE OR REPLACE VIEW vw_olist_operations AS
SELECT o.order_id,
       o.customer_id,
       c.customer_state,
       c.customer_city,
       o.order_status,
       o.order_purchase_timestamp,
       o.order_delivered_customer_date,
       o.order_estimated_delivery_date,
       CASE WHEN o.order_status = 'delivered' AND o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
            WHEN o.order_status = 'delivered' THEN 'On-Time'
            ELSE 'Not Delivered' END AS sla_status,
       i.product_id,
       COALESCE(t.product_category_name_english, 'Unknown') AS category_en,
       i.price,
       i.freight_value,
       (i.price + i.freight_value) AS total_item_value,
       r.review_score
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i ON o.order_id = i.order_id
JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
JOIN olist_products_dataset p ON i.product_id = p.product_id
LEFT JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
LEFT JOIN olist_order_reviews_dataset r ON o.order_id = r.order_id;
