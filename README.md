# Olist E-Commerce SQL Analytics

## Objective
Analyze Olist's e-commerce data using MySQL to answer real business questions around customers, revenue, products, sellers, delivery, and reviews.

## Tools Used
MySQL Community Server, DBeaver

## Dataset
Olist Brazilian E-Commerce dataset (Kaggle) — 7 tables: customers, orders, order_items, order_payments, order_reviews, products, sellers.

## How to Run
1. Import the CSV files into MySQL (create tables matching each CSV).
2. Run the `.sql` files in order (01 through 05; 06 is optional).
3. See `insights.md` for a plain-English summary of findings.

## Structure
- `01_data_exploration_validation.sql` — row counts, duplicates, nulls, date range
- `02_customer_and_order_analysis.sql` — customer distribution, repeat buyers, order trends
- `03_revenue_and_payment_analysis.sql` — total revenue, payment methods, order value
- `04_product_and_seller_analysis.sql` — top categories, top sellers, price analysis
- `05_delivery_and_review_analysis.sql` — delivery time, late deliveries, review scores
- `06_advanced_business_questions.sql` — optional window function queries
- `insights.md` — key findings in plain English

## Notes
`geolocation` and `product_category_name_translation` tables were not used — not needed for this analysis (category names already in English; geolocation would need map-based analysis, out of scope here).
