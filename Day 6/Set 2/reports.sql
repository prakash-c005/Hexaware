/*
Day 6 - Set 2: Insurance Policy Reporting
SQL Server 2025

ASSUMED TABLES / COLUMNS:
customers(customer_id, customer_name, date_of_birth)
policies(policy_id, customer_id, product_id, agent_id, start_date, end_date, premium, status, policy_number)
products(product_id, product_name)
claims(claim_id, policy_id, claim_amount, claim_date, status)
agents(agent_id, agent_name)

Adjust names and status values to match the supplied database.
*/

-- 1. Policies expiring in the next 30 days
SELECT
    policy_id,
    customer_id,
    end_date,
    DATEDIFF(DAY, CAST(GETDATE() AS date), end_date) AS days_until_expiry
FROM policies
WHERE end_date >= CAST(GETDATE() AS date)
  AND end_date < DATEADD(DAY, 31, CAST(GETDATE() AS date))
ORDER BY end_date;

-- 2. Premium collected per product
SELECT
    pr.product_id,
    pr.product_name,
    SUM(p.premium) AS total_premium_collected
FROM products AS pr
JOIN policies AS p ON p.product_id = pr.product_id
WHERE p.status = 'Active'
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium_collected DESC;

-- 3. Customers with more than one active policy
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers AS c
JOIN policies AS p ON p.customer_id = c.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1
ORDER BY active_policy_count DESC;

-- 4. Claim ratio per product (claim amount / premium)
SELECT
    pr.product_name,
    SUM(COALESCE(cl.claim_amount, 0)) AS total_claim_amount,
    SUM(p.premium) AS total_premium,
    ROUND(
        100.0 * SUM(COALESCE(cl.claim_amount, 0)) / NULLIF(SUM(p.premium), 0),
        2
    ) AS claim_ratio_percent
FROM products AS pr
JOIN policies AS p ON p.product_id = pr.product_id
LEFT JOIN claims AS cl ON cl.policy_id = p.policy_id
GROUP BY pr.product_name
ORDER BY claim_ratio_percent DESC;

-- 5. Policies without claims
SELECT p.policy_id, p.customer_id, p.product_id, p.start_date, p.end_date
FROM policies AS p
LEFT JOIN claims AS cl ON cl.policy_id = p.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;

-- 6. Average premium by customer age band
SELECT
    CASE
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 30 THEN 'Below 30'
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 45 THEN '30-44'
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 60 THEN '45-59'
        ELSE '60 and above'
    END AS age_band,
    ROUND(AVG(CAST(p.premium AS decimal(12,2))), 2) AS average_premium
FROM customers AS c
JOIN policies AS p ON p.customer_id = c.customer_id
GROUP BY
    CASE
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 30 THEN 'Below 30'
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 45 THEN '30-44'
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE())
             - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, c.date_of_birth, GETDATE()), c.date_of_birth) > GETDATE()
                    THEN 1 ELSE 0 END < 60 THEN '45-59'
        ELSE '60 and above'
    END
ORDER BY age_band;

-- 7. Monthly new policies
SELECT
    YEAR(start_date) AS policy_year,
    MONTH(start_date) AS policy_month,
    COUNT(*) AS new_policy_count
FROM policies
GROUP BY YEAR(start_date), MONTH(start_date)
ORDER BY policy_year, policy_month;

-- 8. Top 5 agents by premium
SELECT TOP (5)
    a.agent_id,
    a.agent_name,
    SUM(p.premium) AS total_premium
FROM agents AS a
JOIN policies AS p ON p.agent_id = a.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC;

-- Required functions: DATEADD, DATEDIFF, CASE and string functions.
-- Mask policy numbers while displaying only the final four characters.
SELECT
    policy_id,
    CONCAT('XXXX-XXXX-', RIGHT(policy_number, 4)) AS masked_policy_number,
    DATEDIFF(DAY, start_date, GETDATE()) AS policy_age_days,
    CASE
        WHEN end_date < CAST(GETDATE() AS date) THEN 'Expired'
        WHEN end_date <= DATEADD(DAY, 30, CAST(GETDATE() AS date)) THEN 'Expiring soon'
        ELSE 'Active period'
    END AS policy_due_status
FROM policies;

-- WHERE vs HAVING:
-- WHERE filters individual policy rows before grouping; HAVING filters grouped results.
SELECT customer_id, COUNT(*) AS active_policy_count
FROM policies
WHERE status = 'Active'
GROUP BY customer_id
HAVING COUNT(*) > 1;
