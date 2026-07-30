-- =====================================================
-- SECTION 3: REVENUE & PAYMENT ANALYSIS
-- =====================================================

-- Q11. What is the total revenue collected?
-- Concept: SUM
SELECT SUM(payment_value) AS total_revenue
FROM order_payments;

-- Q12. Which payment method generates the highest revenue?
-- Concept: JOIN, SUM, GROUP BY
SELECT payment_type, SUM(payment_value) AS total_revenue
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;

-- Q13. What is the average order value?
-- Concept: AVG
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT order_id, SUM(payment_value) AS order_total
    FROM order_payments
    GROUP BY order_id
) AS order_totals;

-- Q14. Which month had the highest revenue?
-- Concept: Date functions, SUM, JOIN
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    SUM(p.payment_value) AS monthly_revenue
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY monthly_revenue DESC;

-- Q15. How many orders used installment payments, and what's the average installment count?
-- Concept: AVG, WHERE
SELECT
    COUNT(*) AS orders_with_installments,
    AVG(payment_installments) AS avg_installments
FROM order_payments
WHERE payment_installments > 1;

-- Q16. Top 5 states by revenue
-- Concept: JOIN, SUM, ORDER BY, LIMIT
SELECT c.customer_state, SUM(p.payment_value) AS state_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY state_revenue DESC
LIMIT 5;
