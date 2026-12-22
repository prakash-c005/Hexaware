/*
Day 6 - Set 3: Telecom Usage and Billing Reporting
SQL Server 2025

ASSUMED TABLES / COLUMNS:
subscribers(subscriber_id, subscriber_name, circle, plan_id)
plans(plan_id, plan_name, data_limit_mb)
call_records(call_id, subscriber_id, call_date, duration_seconds, data_used_mb)
invoices(invoice_id, subscriber_id, invoice_number, invoice_date, due_date, amount, paid_date)

Adjust names/units if the trainer's schema differs.
*/

-- 1. Total call minutes per plan
SELECT
    pl.plan_id,
    pl.plan_name,
    ROUND(SUM(COALESCE(cr.duration_seconds, 0)) / 60.0, 2) AS total_call_minutes
FROM plans AS pl
JOIN subscribers AS s ON s.plan_id = pl.plan_id
LEFT JOIN call_records AS cr ON cr.subscriber_id = s.subscriber_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY total_call_minutes DESC;

-- 2. Subscribers exceeding their data limit
SELECT
    s.subscriber_id,
    s.subscriber_name,
    pl.plan_name,
    pl.data_limit_mb,
    SUM(COALESCE(cr.data_used_mb, 0)) AS total_data_used_mb
FROM subscribers AS s
JOIN plans AS pl ON pl.plan_id = s.plan_id
JOIN call_records AS cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, pl.plan_name, pl.data_limit_mb
HAVING SUM(COALESCE(cr.data_used_mb, 0)) > pl.data_limit_mb
ORDER BY total_data_used_mb DESC;

-- 3. Month-wise revenue
SELECT
    YEAR(invoice_date) AS revenue_year,
    MONTH(invoice_date) AS revenue_month,
    ROUND(SUM(amount), 2) AS monthly_revenue
FROM invoices
GROUP BY YEAR(invoice_date), MONTH(invoice_date)
ORDER BY revenue_year, revenue_month;

-- 4. Invoices overdue by more than 15 days and not paid
SELECT
    invoice_id,
    invoice_number,
    subscriber_id,
    due_date,
    DATEDIFF(DAY, due_date, CAST(GETDATE() AS date)) AS overdue_days,
    amount
FROM invoices
WHERE paid_date IS NULL
  AND due_date < DATEADD(DAY, -15, CAST(GETDATE() AS date))
ORDER BY overdue_days DESC;

-- 5. Subscribers with no usage
SELECT s.subscriber_id, s.subscriber_name
FROM subscribers AS s
LEFT JOIN call_records AS cr ON cr.subscriber_id = s.subscriber_id
WHERE cr.call_id IS NULL
ORDER BY s.subscriber_id;

-- 6. Average revenue per user (ARPU) by circle
SELECT
    s.circle,
    ROUND(SUM(i.amount) / NULLIF(COUNT(DISTINCT s.subscriber_id), 0), 2) AS arpu
FROM subscribers AS s
LEFT JOIN invoices AS i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

-- 7. Plan popularity
SELECT
    pl.plan_id,
    pl.plan_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans AS pl
LEFT JOIN subscribers AS s ON s.plan_id = pl.plan_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY subscriber_count DESC;

-- 8. Top 10 data consumers
SELECT TOP (10)
    s.subscriber_id,
    s.subscriber_name,
    SUM(COALESCE(cr.data_used_mb, 0)) AS total_data_used_mb
FROM subscribers AS s
JOIN call_records AS cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used_mb DESC;

-- String/date functions: format invoice numbers and calculate due-date status.
SELECT
    invoice_id,
    CONCAT('INV-', RIGHT(CONCAT('000000', CAST(invoice_id AS varchar(6))), 6)) AS formatted_invoice_number,
    FORMAT(invoice_date, 'dd-MMM-yyyy') AS invoice_date_display,
    FORMAT(due_date, 'dd-MMM-yyyy') AS due_date_display,
    CASE
        WHEN paid_date IS NOT NULL THEN 'Paid'
        WHEN due_date < CAST(GETDATE() AS date) THEN 'Overdue'
        ELSE 'Not yet due'
    END AS due_date_status
FROM invoices;

-- NULL effect on SUM and AVG:
-- SUM and AVG ignore NULL values. COALESCE can be used when NULL usage should count as zero.
SELECT
    COUNT(*) AS usage_rows,
    COUNT(data_used_mb) AS rows_with_data_value,
    SUM(data_used_mb) AS sum_ignoring_nulls,
    AVG(data_used_mb) AS average_ignoring_nulls,
    SUM(COALESCE(data_used_mb, 0)) AS sum_treating_null_as_zero,
    AVG(COALESCE(data_used_mb, 0)) AS average_treating_null_as_zero
FROM call_records;
