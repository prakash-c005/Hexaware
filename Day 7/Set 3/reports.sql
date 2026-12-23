-- DAY 7 SET 3: RETAIL RETURNS AND REFUNDS
-- Assumed tables: products(product_id,product_name), customers(customer_id,customer_name),
-- stores(store_id,store_name,region), employees(employee_id,employee_name,manager_id),
-- sales(sale_id,customer_id,store_id), sale_items(sale_item_id,sale_id,product_id,quantity),
-- returns(return_id,sale_item_id,return_date), refunds(refund_id,return_id,refund_amount),
-- returns_feedback(feedback_id,return_id,feedback_text,rating)

-- Q1 Products with return rate above 10 percent
WITH Sold AS (SELECT product_id,SUM(quantity) units_sold FROM sale_items GROUP BY product_id),
Returned AS (SELECT si.product_id,SUM(si.quantity) units_returned FROM returns r
 JOIN sale_items si ON si.sale_item_id=r.sale_item_id GROUP BY si.product_id)
SELECT p.product_id,p.product_name,s.units_sold,COALESCE(r.units_returned,0) units_returned,
 ROUND(100.0*COALESCE(r.units_returned,0)/NULLIF(s.units_sold,0),2) return_rate_percent
FROM products p JOIN Sold s ON s.product_id=p.product_id
LEFT JOIN Returned r ON r.product_id=p.product_id
WHERE 100.0*COALESCE(r.units_returned,0)/NULLIF(s.units_sold,0)>10;

-- Q2 Customers with returns but no refund
SELECT DISTINCT c.customer_id,c.customer_name,r.return_id
FROM customers c JOIN sales s ON s.customer_id=c.customer_id
JOIN sale_items si ON si.sale_id=s.sale_id JOIN returns r ON r.sale_item_id=si.sale_item_id
LEFT JOIN refunds f ON f.return_id=r.return_id WHERE f.refund_id IS NULL;

-- Q3 Store(s) with highest refund value
SELECT st.store_id,st.store_name,SUM(f.refund_amount) total_refund
FROM stores st JOIN sales s ON s.store_id=st.store_id
JOIN sale_items si ON si.sale_id=s.sale_id JOIN returns r ON r.sale_item_id=si.sale_item_id
JOIN refunds f ON f.return_id=r.return_id
GROUP BY st.store_id,st.store_name
HAVING SUM(f.refund_amount)=(SELECT MAX(x.total_refund) FROM
 (SELECT SUM(f2.refund_amount) total_refund FROM sales s2
  JOIN sale_items si2 ON si2.sale_id=s2.sale_id JOIN returns r2 ON r2.sale_item_id=si2.sale_item_id
  JOIN refunds f2 ON f2.return_id=r2.return_id GROUP BY s2.store_id) x);

-- Q4 Employees and managers: self LEFT JOIN
SELECT e.employee_id,e.employee_name,m.employee_name manager_name
FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id;

-- Q5 Stores with refund totals greater than ANY other store in same region
WITH SR AS (SELECT st.store_id,st.store_name,st.region,COALESCE(SUM(f.refund_amount),0) refund_total
 FROM stores st LEFT JOIN sales s ON s.store_id=st.store_id
 LEFT JOIN sale_items si ON si.sale_id=s.sale_id LEFT JOIN returns r ON r.sale_item_id=si.sale_item_id
 LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name,st.region)
SELECT a.* FROM SR a WHERE a.refund_total>ANY
 (SELECT b.refund_total FROM SR b WHERE b.region=a.region AND b.store_id<>a.store_id);

-- Q6 Stores with refund totals greater than ALL other stores in same region
WITH SR AS (SELECT st.store_id,st.store_name,st.region,COALESCE(SUM(f.refund_amount),0) refund_total
 FROM stores st LEFT JOIN sales s ON s.store_id=st.store_id
 LEFT JOIN sale_items si ON si.sale_id=s.sale_id LEFT JOIN returns r ON r.sale_item_id=si.sale_item_id
 LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name,st.region)
SELECT a.* FROM SR a WHERE a.refund_total>ALL
 (SELECT b.refund_total FROM SR b WHERE b.region=a.region AND b.store_id<>a.store_id);

-- Q7 NOT IN NULL pitfall demonstration
SELECT customer_id,customer_name FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM sales);
-- Correct NULL-safe alternative
SELECT c.customer_id,c.customer_name FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM sales s WHERE s.customer_id=c.customer_id);

-- Q8 Returns with feedback: INNER JOIN
SELECT r.return_id,r.return_date,f.feedback_text,f.rating
FROM returns r JOIN returns_feedback f ON f.return_id=r.return_id;

-- Q9 Nested subquery: products whose return count exceeds average product return count
SELECT p.product_id,p.product_name,
 (SELECT COUNT(*) FROM returns r JOIN sale_items si ON si.sale_item_id=r.sale_item_id
  WHERE si.product_id=p.product_id) return_count
FROM products p
WHERE (SELECT COUNT(*) FROM returns r JOIN sale_items si ON si.sale_item_id=r.sale_item_id
 WHERE si.product_id=p.product_id) >
 (SELECT AVG(CAST(x.return_count AS decimal(10,2))) FROM
  (SELECT COUNT(*) return_count FROM returns r2 JOIN sale_items si2
   ON si2.sale_item_id=r2.sale_item_id GROUP BY si2.product_id) x);

-- Q10 Nested aggregate: customers whose refund total is above customer average
WITH CR AS (SELECT c.customer_id,c.customer_name,COALESCE(SUM(f.refund_amount),0) refund_total
 FROM customers c LEFT JOIN sales s ON s.customer_id=c.customer_id
 LEFT JOIN sale_items si ON si.sale_id=s.sale_id LEFT JOIN returns r ON r.sale_item_id=si.sale_item_id
 LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY c.customer_id,c.customer_name)
SELECT * FROM CR WHERE refund_total>(SELECT AVG(refund_total) FROM CR);
