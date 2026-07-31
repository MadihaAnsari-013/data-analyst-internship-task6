# Task 6: Sales Trend Analysis Using Aggregations

**Internship:** Data Analyst Internship — Elevate Labs  
**Tool used:** MySQL + MySQL Workbench

## Objective

Analyze monthly revenue and order volume from an online sales database using SQL aggregation techniques including GROUP BY, HAVING, JOINs, Subqueries, and Views.

## Dataset

**online_sales** table — 48 transactions (2022–2023) with the following structure:

| Column | Type | Description |
|---|---|---|
| order_id | INT (PK) | Unique order identifier |
| order_date | DATE | Date of the order |
| amount | DECIMAL | Order value in currency |
| product_id | VARCHAR | Product reference |
| category | VARCHAR | Product category (Electronics, Clothing, Home) |
| region | VARCHAR | Geographic region |
| customer_id | INT | Customer reference |

**products** table — 5 products with cost price and brand info (used for JOIN queries)

## SQL Concepts Covered

### 1. Basic SELECT, WHERE, ORDER BY
- Filtering rows by category, amount, year
- Sorting results ascending/descending

### 2. GROUP BY + Aggregate Functions
- `SUM()` — monthly and category-wise total revenue
- `COUNT(DISTINCT)` — unique order volume per month
- `AVG()` — average order value
- `ROUND()` — cleaner decimal output

### 3. HAVING Clause
- Filtering groups after aggregation
- Difference between WHERE (row-level) and HAVING (group-level)

### 4. JOINs
- `INNER JOIN` — orders with product details + profit calculation
- `LEFT JOIN` — all products including those with no orders

### 5. Subqueries
- Subquery in WHERE: orders above average amount
- Subquery in FROM: category analysis on filtered year data

### 6. Views
- `monthly_revenue_summary` — reusable monthly trend view
- `category_performance` — brand + category profit view

## Key Findings

- **Electronics** generated the highest total revenue across all categories
- **December** was consistently the highest revenue month (festive season effect)
- Orders **above average amount** were mostly Electronics — high-value category
- **TechBrand** had the highest total profit margin across all brands
- Monthly revenue showed an **upward trend** from 2022 to 2023

## Files in this Repository

| File | Description |
|---|---|
| `task6_sales_analysis.sql` | Complete SQL script — all queries |
| `screenshots/` | MySQL Workbench output screenshots |
| `README.md` | This file |

## Tools Used

- **MySQL 8.0** — database engine
- **MySQL Workbench** — GUI for writing and running queries

## What I Learned

- How to use `GROUP BY` with `YEAR()` and `MONTH()` to analyze time trends
- Difference between `WHERE` (filters rows) and `HAVING` (filters groups)
- Difference between `COUNT(*)` and `COUNT(DISTINCT col)`
- How `INNER JOIN` vs `LEFT JOIN` behave differently with unmatched rows
- How subqueries work as temporary tables or inline filters
- How to create reusable `VIEW`s for complex repeated queries
- How to handle `NULL` values using `IS NULL` and `COALESCE()`