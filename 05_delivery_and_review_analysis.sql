-- =====================================================
-- SECTION 5: DELIVERY & REVIEW ANALYSIS
-- =====================================================

-- Q22. What's the average delivery time (purchase to delivery), in days?
-- Concept: Date diff functions
SELECT
    AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- Q23. Which states have the slowest average delivery time?
-- Concept: JOIN, AVG, GROUP BY
SELECT
    c.customer_state,
    AVG(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)) AS avg_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;

-- Q24. Does late delivery correlate with a lower review score?
-- Concept: JOIN, CASE, AVG
SELECT
    CASE
        WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    AVG(r.review_score) AS avg_review_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;

-- Q25. What's the average review score overall?
-- Concept: AVG
SELECT AVG(review_score) AS avg_review_score
FROM order_reviews;

-- Q26. Which product categories get the worst reviews?
-- Concept: JOIN, AVG, GROUP BY, ORDER BY
SELECT p.product_category_name, AVG(r.review_score) AS avg_review_score
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN order_reviews r ON oi.order_id = r.order_id
GROUP BY p.product_category_name
ORDER BY avg_review_score ASC;

-- Q27. What % of orders were delivered late vs on time?
-- Concept: CASE, COUNT
SELECT
    CASE
        WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    COUNT(*) AS order_count
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;
