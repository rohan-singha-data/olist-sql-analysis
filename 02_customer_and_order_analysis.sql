-- =====================================================
-- SECTION 2: CUSTOMER & ORDER ANALYSIS
-- =====================================================

-- Q6. Which states have the most customers?
-- Concept: GROUP BY, ORDER BY
SELECT customer_state, COUNT(*) AS customer_count
FROM customers
GROUP BY customer_state
ORDER BY customer_count DESC;

-- Q7. What's the average number of orders per customer?
-- Concept: COUNT, GROUP BY (subquery to get per-customer counts first)
SELECT AVG(order_count) AS avg_orders_per_customer
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) AS customer_orders;

-- Q8. What % of customers are repeat buyers (more than 1 order)?
-- Concept: HAVING COUNT > 1
SELECT
    (SELECT COUNT(*) FROM (
        SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(*) > 1
    ) AS repeat_customers) AS repeat_buyers,
    (SELECT COUNT(DISTINCT customer_id) FROM orders) AS total_customers;

-- Q9. Which month had the most orders?
-- Concept: Date functions, GROUP BY
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY total_orders DESC;

-- Q10. What's the breakdown of order statuses?
-- Concept: GROUP BY, COUNT
SELECT order_status, COUNT(*) AS status_count
FROM orders
GROUP BY order_status
ORDER BY status_count DESC;
