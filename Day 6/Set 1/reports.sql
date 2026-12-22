/*
Day 6 - Set 1: Retail Sales Reporting
SQL Server 2025

ASSUMED TABLES / COLUMNS (adjust names if your trainer's schema differs):
customers(customer_id, customer_name, city)
orders(order_id, customer_id, order_date, payment_id)
order_items(order_item_id, order_id, product_id, quantity, unit_price)
products(product_id, product_name, category)

Revenue is calculated as quantity * unit_price.
*/

-- 1. Top 5 products by revenue
SELECT TOP (5)
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products AS p
JOIN order_items AS oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- 2. Month-wise sales
SELECT
    YEAR(o.order_date) AS sales_year,
    MONTH(o.order_date) AS sales_month,
    FORMAT(o.order_date, 'yyyy-MM') AS sales_month_label,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY YEAR(o.order_date), MONTH(o.order_date), FORMAT(o.order_date, 'yyyy-MM')
ORDER BY sales_year, sales_month;

-- 3. Customers with more than three orders (HAVING)
SELECT
    c.customer_id,
    UPPER(c.customer_name) AS customer_name,
    COUNT(o.order_id) AS order_count
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3
ORDER BY order_count DESC;

-- 4. Average basket value per city
WITH OrderTotals AS (
    SELECT
        o.order_id,
        c.city,
        SUM(oi.quantity * oi.unit_price) AS basket_value
    FROM orders AS o
    JOIN customers AS c ON c.customer_id = o.customer_id
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, c.city
)
SELECT city, ROUND(AVG(basket_value), 2) AS average_basket_value
FROM OrderTotals
GROUP BY city
ORDER BY average_basket_value DESC;

-- 5. Orders without payment (LEFT JOIN)
-- Assumes payments(payment_id, order_id, payment_date, amount) exists.
SELECT o.order_id, o.customer_id, o.order_date
FROM orders AS o
LEFT JOIN payments AS pay ON pay.order_id = o.order_id
WHERE pay.payment_id IS NULL
ORDER BY o.order_date;

-- 6. Customers with no orders
SELECT c.customer_id, c.customer_name, c.city
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

-- 7. Product-category revenue share
WITH CategoryRevenue AS (
    SELECT p.category, SUM(oi.quantity * oi.unit_price) AS category_revenue
    FROM products AS p
    JOIN order_items AS oi ON oi.product_id = p.product_id
    GROUP BY p.category
),
TotalRevenue AS (
    SELECT SUM(category_revenue) AS total_revenue
    FROM CategoryRevenue
)
SELECT
    cr.category,
    ROUND(cr.category_revenue, 2) AS category_revenue,
    ROUND(100.0 * cr.category_revenue / NULLIF(tr.total_revenue, 0), 2) AS revenue_share_percent
FROM CategoryRevenue AS cr
CROSS JOIN TotalRevenue AS tr
ORDER BY category_revenue DESC;

-- 8. Day with the highest sales
SELECT TOP (1)
    CAST(o.order_date AS date) AS sales_day,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_sales
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY CAST(o.order_date AS date)
ORDER BY daily_sales DESC, sales_day;

-- Customer-friendly output using CONCAT, DATEDIFF and UPPER.
-- This query also demonstrates string/date functions requested in the assignment.
SELECT
    CONCAT(UPPER(c.customer_name), ' - ', c.city) AS customer_display,
    o.order_id,
    FORMAT(o.order_date, 'dd-MMM-yyyy') AS formatted_order_date,
    DATEDIFF(DAY, o.order_date, GETDATE()) AS days_since_order,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_name, c.city, o.order_id, o.order_date
ORDER BY o.order_date DESC;

-- NULL behaviour demonstration:
-- COUNT(*) counts every row; COUNT(payment_id) ignores NULL payment IDs;
-- AVG(amount) ignores NULL amounts.
SELECT
    COUNT(*) AS total_rows,
    COUNT(pay.payment_id) AS rows_with_payment,
    AVG(CAST(pay.amount AS decimal(12,2))) AS average_payment_amount
FROM orders AS o
LEFT JOIN payments AS pay ON pay.order_id = o.order_id;
