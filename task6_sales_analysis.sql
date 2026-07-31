-- ============================================
-- Task 6: Sales Trend Analysis Using Aggregations
-- Dataset: online_sales (custom dataset)
-- Tool: MySQL 8.0 + MySQL Workbench
-- ============================================

USE sales_db;

-- ============================================
-- QUERY 1: Basic SELECT, WHERE, ORDER BY
-- ============================================
SELECT * FROM online_sales LIMIT 10;

SELECT * FROM online_sales
WHERE category = 'Electronics';

SELECT * FROM online_sales
WHERE amount > 2000
AND YEAR(order_date) = 2023
ORDER BY amount DESC;

-- ============================================
-- QUERY 2: Monthly Revenue Analysis
-- Business Question: Revenue trend month by month?
-- Concepts: GROUP BY, SUM, COUNT DISTINCT
-- ============================================
SELECT
    YEAR(order_date)                 AS year,
    MONTH(order_date)                AS month,
    ROUND(SUM(amount), 2)            AS total_revenue,
    COUNT(DISTINCT order_id)         AS total_orders,
    ROUND(AVG(amount), 2)            AS avg_order_value
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year ASC, month ASC;

-- ============================================
-- QUERY 3: Category-wise Revenue
-- ============================================
SELECT
    category,
    COUNT(DISTINCT order_id)         AS total_orders,
    ROUND(SUM(amount), 2)            AS total_revenue,
    ROUND(AVG(amount), 2)            AS avg_order_value
FROM online_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- ============================================
-- QUERY 4: Top 3 Months by Sales
-- Concepts: ORDER BY DESC, LIMIT
-- ============================================
SELECT
    YEAR(order_date)      AS year,
    MONTH(order_date)     AS month,
    ROUND(SUM(amount), 2) AS total_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY total_revenue DESC
LIMIT 3;

-- ============================================
-- QUERY 5: HAVING Clause
-- Difference from WHERE: filters groups not rows
-- ============================================
SELECT
    YEAR(order_date)      AS year,
    MONTH(order_date)     AS month,
    ROUND(SUM(amount), 2) AS total_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
HAVING SUM(amount) > 5000
ORDER BY total_revenue DESC;

-- ============================================
-- QUERY 6: COUNT(*) vs COUNT(DISTINCT)
-- ============================================
SELECT
    YEAR(order_date)             AS year,
    MONTH(order_date)            AS month,
    COUNT(*)                     AS total_rows,
    COUNT(DISTINCT order_id)     AS unique_orders,
    COUNT(DISTINCT customer_id)  AS unique_customers
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- ============================================
-- QUERY 7: INNER JOIN — Profit per order
-- ============================================
SELECT
    o.order_id,
    o.order_date,
    o.amount,
    p.product_name,
    p.brand,
    p.cost_price,
    ROUND(o.amount - p.cost_price, 2) AS profit
FROM online_sales o
INNER JOIN products p ON o.product_id = p.product_id
ORDER BY profit DESC;

-- ============================================
-- QUERY 8: LEFT JOIN — All products including no orders
-- ============================================
SELECT
    p.product_id,
    p.product_name,
    COUNT(o.order_id)        AS total_orders,
    ROUND(SUM(o.amount), 2)  AS total_revenue
FROM products p
LEFT JOIN online_sales o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- ============================================
-- QUERY 9: Subquery — Orders above average amount
-- ============================================
SELECT order_id, order_date, amount, category
FROM online_sales
WHERE amount > (SELECT AVG(amount) FROM online_sales)
ORDER BY amount DESC;

-- ============================================
-- QUERY 10: NULL Handling
-- ============================================
SELECT * FROM online_sales WHERE amount IS NULL;

SELECT
    order_id,
    COALESCE(amount, 0)           AS amount,
    COALESCE(category, 'Unknown') AS category
FROM online_sales;

-- ============================================
-- QUERY 11: VIEW — Monthly Revenue Summary
-- ============================================
CREATE OR REPLACE VIEW monthly_revenue_summary AS
SELECT
    YEAR(order_date)          AS year,
    MONTH(order_date)         AS month,
    ROUND(SUM(amount), 2)     AS total_revenue,
    COUNT(DISTINCT order_id)  AS total_orders,
    ROUND(AVG(amount), 2)     AS avg_order_value
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

SELECT * FROM monthly_revenue_summary;
SELECT * FROM monthly_revenue_summary WHERE total_revenue > 5000;

-- ============================================
-- QUERY 12: Region-wise Performance
-- ============================================
SELECT
    region,
    COUNT(DISTINCT order_id)   AS total_orders,
    ROUND(SUM(amount), 2)      AS total_revenue,
    ROUND(AVG(amount), 2)      AS avg_order_value
FROM online_sales
GROUP BY region
ORDER BY total_revenue DESC;
