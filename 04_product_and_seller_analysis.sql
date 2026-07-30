-- =====================================================
-- SECTION 4: PRODUCT & SELLER ANALYSIS
-- =====================================================

-- Q17. Which product categories sell the most (by order count)?
-- Concept: JOIN, COUNT, GROUP BY
SELECT p.product_category_name, COUNT(*) AS items_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY items_sold DESC;

-- Q18. Which categories generate the most revenue?
-- Concept: JOIN, SUM
SELECT p.product_category_name, SUM(oi.price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY category_revenue DESC;

-- Q19. Top 10 sellers by revenue
-- Concept: JOIN, SUM, ORDER BY, LIMIT
SELECT s.seller_id, SUM(oi.price) AS seller_revenue
FROM order_items oi
JOIN sellers s ON oi.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY seller_revenue DESC
LIMIT 10;

-- Q20. Average price by category
-- Concept: AVG, GROUP BY
SELECT p.product_category_name, AVG(oi.price) AS avg_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY avg_price DESC;
