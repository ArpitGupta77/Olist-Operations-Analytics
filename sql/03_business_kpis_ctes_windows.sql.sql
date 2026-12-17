USE olist_db;

-- Q1. Monthly Revenue & MoM % Growth (CTE + LAG)
WITH monthly_rev AS (
    SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS ym,
           ROUND(SUM(i.price + i.freight_value), 2) AS revenue,
           COUNT(DISTINCT o.order_id) AS orders
    FROM olist_orders_dataset o
    JOIN olist_order_items_dataset i ON o.order_id = i.order_id
    WHERE o.order_status <> 'canceled'
    GROUP BY ym
)
SELECT ym, orders, revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY ym)) * 100.0 / NULLIF(LAG(revenue) OVER (ORDER BY ym), 0), 2) AS mom_growth_pct
FROM monthly_rev
ORDER BY ym;

-- Q2. 80/20 Pareto Category Revenue Share (Running Total Window)
WITH cat_rev AS (
    SELECT COALESCE(t.product_category_name_english, 'Unknown') AS category,
           ROUND(SUM(i.price + i.freight_value), 2) AS revenue
    FROM olist_order_items_dataset i
    JOIN olist_products_dataset p ON i.product_id = p.product_id
    LEFT JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
    GROUP BY category
)
SELECT category, revenue,
       ROUND(SUM(revenue) OVER (ORDER BY revenue DESC) * 100.0 / SUM(revenue) OVER (), 2) AS cum_rev_pct
FROM cat_rev
ORDER BY revenue DESC;

-- Q3. Top 3 Categories per Customer State (DENSE_RANK)
WITH state_cat AS (
    SELECT c.customer_state,
           COALESCE(t.product_category_name_english, 'Unknown') AS category,
           ROUND(SUM(i.price + i.freight_value), 2) AS revenue,
           DENSE_RANK() OVER (PARTITION BY c.customer_state ORDER BY SUM(i.price + i.freight_value) DESC) AS rnk
    FROM olist_order_items_dataset i
    JOIN olist_orders_dataset o ON i.order_id = o.order_id
    JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
    JOIN olist_products_dataset p ON i.product_id = p.product_id
    LEFT JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
    GROUP BY c.customer_state, category
)
SELECT * FROM state_cat WHERE rnk <= 3 ORDER BY customer_state, rnk;

-- Q4. Delivery SLA Impact on Review Scores (CASE WHEN)
SELECT CASE
           WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
           ELSE 'On-Time'
       END AS sla_status,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(AVG(r.review_score), 2) AS avg_review_score,
       ROUND(AVG(DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date)), 1) AS avg_delay_days
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
GROUP BY sla_status;

-- Q5. Freight-to-Price Cost Leakage by Category
SELECT COALESCE(t.product_category_name_english, 'Unknown') AS category,
       ROUND(SUM(i.price), 2) AS product_sales,
       ROUND(SUM(i.freight_value), 2) AS freight_total,
       ROUND(SUM(i.freight_value) * 100.0 / NULLIF(SUM(i.price), 0), 2) AS freight_ratio_pct
FROM olist_order_items_dataset i
JOIN olist_products_dataset p ON i.product_id = p.product_id
LEFT JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
GROUP BY category
HAVING COUNT(*) >= 100
ORDER BY freight_ratio_pct DESC;
