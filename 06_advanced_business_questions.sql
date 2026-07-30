-- =====================================================
-- SECTION 6: ADVANCED (OPTIONAL)
-- These queries use concepts not yet learned
-- (multi-table JOIN + CASE combined, window functions).
-- Complete these after mastering the required concepts.
-- =====================================================

-- Q21. Which sellers have many orders but a low average review score?
-- Concept: CASE, JOIN across 3 tables, AVG
SELECT
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    AVG(r.review_score) AS avg_review_score,
    CASE
        WHEN AVG(r.review_score) < 3 THEN 'Needs Attention'
        ELSE 'Healthy'
    END AS seller_status
FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
JOIN order_reviews r ON oi.order_id = r.order_id
GROUP BY s.seller_id
HAVING total_orders > 10
ORDER BY avg_review_score ASC;

-- Q28. Rank sellers by revenue within each state
-- Concept: Window function - RANK() OVER (PARTITION BY ...)
SELECT
    s.seller_state,
    s.seller_id,
    SUM(oi.price) AS seller_revenue,
    RANK() OVER (PARTITION BY s.seller_state ORDER BY SUM(oi.price) DESC) AS state_rank
FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_state, s.seller_id;

-- Q29. Running total of monthly revenue over time
-- Concept: Window function - SUM() OVER (ORDER BY ...)
SELECT
    order_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (ORDER BY order_month) AS running_total
FROM (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        SUM(p.payment_value) AS monthly_revenue
    FROM orders o
    JOIN order_payments p ON o.order_id = p.order_id
    GROUP BY order_month
) AS monthly_totals;
