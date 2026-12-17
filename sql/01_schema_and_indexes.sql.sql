CREATE DATABASE IF NOT EXISTS olist_db;
USE olist_db;

-- Run after importing the 7 CSVs as tables matching their filenames
CREATE INDEX idx_orders_purchase ON olist_orders_dataset (order_purchase_timestamp(20));
CREATE INDEX idx_orders_customer ON olist_orders_dataset (customer_id(40));
CREATE INDEX idx_items_order ON olist_order_items_dataset (order_id(40));
CREATE INDEX idx_items_product ON olist_order_items_dataset (product_id(40));
CREATE INDEX idx_payments_order ON olist_order_payments_dataset (order_id(40));
CREATE INDEX idx_reviews_order ON olist_order_reviews_dataset (order_id(40));
CREATE INDEX idx_orders_id ON olist_orders_dataset (order_id(40));
CREATE INDEX idx_customers_id ON olist_customers_dataset (customer_id(40));
CREATE INDEX idx_products_id ON olist_products_dataset (product_id(40));
