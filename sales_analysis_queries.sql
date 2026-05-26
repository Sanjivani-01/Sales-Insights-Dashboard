
-- ============================================
-- SALES ANALYSIS SQL QUERIES (INTERVIEW LEVEL)
-- ============================================

-- 1. Total Sales Amount and Quantity
SELECT 
    SUM(sales_amount) AS total_sales,
    SUM(sales_qty) AS total_quantity
FROM transaction;

-- 2. Top 5 Customers by Sales
SELECT 
    c.customer_name,
    SUM(t.sales_amount) AS total_sales
FROM transaction t
JOIN customer c
ON t.customer_code = c.customer_code
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 5;

-- 3. Sales by Market
SELECT 
    m.markets_name,
    SUM(t.sales_amount) AS total_sales
FROM transaction t
JOIN markets m
ON t.market_code = m.markets_code
GROUP BY m.markets_name
ORDER BY total_sales DESC;

-- 4. Monthly Sales Trend
SELECT 
    d.year,
    d.month_name,
    SUM(t.sales_amount) AS monthly_sales
FROM transaction t
JOIN date d
ON t.order_date = d.date
GROUP BY d.year, d.month_name
ORDER BY d.year;

-- 5. Product-wise Sales Performance
SELECT 
    p.product_code,
    p.product_type,
    SUM(t.sales_amount) AS total_sales,
    SUM(t.sales_qty) AS total_quantity
FROM transaction t
JOIN products p
ON t.product_code = p.product_code
GROUP BY p.product_code, p.product_type
ORDER BY total_sales DESC;

-- 6. Detect Negative or Invalid Sales
SELECT *
FROM transaction
WHERE sales_amount <= 0;

-- 7. Customer Contribution Percentage
SELECT 
    c.customer_name,
    SUM(t.sales_amount) AS customer_sales,
    ROUND(
        (SUM(t.sales_amount) * 100.0) /
        (SELECT SUM(sales_amount) FROM transaction),
        2
    ) AS contribution_percentage
FROM transaction t
JOIN customer c
ON t.customer_code = c.customer_code
GROUP BY c.customer_name
ORDER BY contribution_percentage DESC;

-- 8. Year-wise Sales Growth
SELECT 
    d.year,
    SUM(t.sales_amount) AS yearly_sales
FROM transaction t
JOIN date d
ON t.order_date = d.date
GROUP BY d.year
ORDER BY d.year;

-- 9. Highest Selling Market and Product
SELECT 
    m.markets_name,
    p.product_code,
    SUM(t.sales_amount) AS total_sales
FROM transaction t
JOIN markets m
ON t.market_code = m.markets_code
JOIN products p
ON t.product_code = p.product_code
GROUP BY m.markets_name, p.product_code
ORDER BY total_sales DESC
LIMIT 1;

-- 10. Average Order Value
SELECT 
    ROUND(AVG(sales_amount), 2) AS avg_order_value
FROM transaction;

-- BONUS: Running Total Sales
SELECT 
    d.date,
    SUM(t.sales_amount) AS daily_sales,
    SUM(SUM(t.sales_amount)) OVER (
        ORDER BY d.date
    ) AS running_total
FROM transaction t
JOIN date d
ON t.order_date = d.date
GROUP BY d.date;
