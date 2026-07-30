-- =====================================================
-- SECTION 1: DATA EXPLORATION & VALIDATION
-- =====================================================

-- Q1. How many rows does each table have?
-- Concept: COUNT

SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS order_count FROM orders;
SELECT COUNT(*) AS order_item_count FROM order_items;
SELECT COUNT(*) AS payment_count FROM order_payments;
SELECT COUNT(*) AS review_count FROM order_reviews;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS seller_count FROM sellers;

-- Q2. Are there duplicate order IDs in the orders table?
-- Concept: GROUP BY, HAVING
SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Q3. How many orders have a NULL delivered_customer_date?
-- Concept: WHERE IS NULL
SELECT COUNT(*) AS undelivered_orders
FROM orders
WHERE order_delivered_customer_date IS NULL;

-- Q4. What date range does the orders data cover?
-- Concept: MIN, MAX
SELECT
    MIN(order_purchase_timestamp) AS earliest_order,
    MAX(order_purchase_timestamp) AS latest_order
FROM orders;

-- Q5. How many unique customers placed orders, vs total orders?
-- Concept: COUNT DISTINCT
SELECT
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(order_id) AS total_orders
FROM orders;
