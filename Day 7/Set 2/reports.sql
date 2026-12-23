-- DAY 7 SET 2: BANK LOAN PORTFOLIO
-- Assumed tables: branches(branch_id,branch_name,region), customers(customer_id,customer_name),
-- loans(loan_id,customer_id,branch_id,loan_amount,status,instalments_due,instalments_paid),
-- repayments(repayment_id,loan_id,repayment_date,amount), guarantors(guarantor_id,loan_id,customer_id)

-- Q1 Loans overdue by more than three instalments
SELECT loan_id,customer_id,branch_id,instalments_due,instalments_paid,
 instalments_due-instalments_paid AS overdue_instalments
FROM loans WHERE instalments_due-instalments_paid>3;

-- Q2 Customers with loans in more than one branch
SELECT c.customer_id,c.customer_name,COUNT(DISTINCT l.branch_id) branch_count
FROM customers c JOIN loans l ON l.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name HAVING COUNT(DISTINCT l.branch_id)>1;

-- Q3 Guarantors who are also borrowers
SELECT DISTINCT g.customer_id,c.customer_name,g.loan_id
FROM guarantors g JOIN loans l ON l.customer_id=g.customer_id
JOIN customers c ON c.customer_id=g.customer_id;

-- Q4 Branches with no loans
SELECT b.branch_id,b.branch_name FROM branches b
LEFT JOIN loans l ON l.branch_id=b.branch_id WHERE l.loan_id IS NULL;

-- Q5 Customer exposure greater than branch average (correlated subquery)
WITH CE AS (SELECT customer_id,branch_id,SUM(loan_amount) exposure FROM loans GROUP BY customer_id,branch_id)
SELECT ce.customer_id,c.customer_name,ce.branch_id,ce.exposure
FROM CE ce JOIN customers c ON c.customer_id=ce.customer_id
WHERE ce.exposure > (SELECT AVG(x.exposure) FROM
 (SELECT customer_id,SUM(loan_amount) exposure FROM loans
  WHERE branch_id=ce.branch_id GROUP BY customer_id) x);

-- Q6 Customers with a loan but no repayment in the last 60 days
SELECT c.customer_id,c.customer_name FROM customers c
WHERE EXISTS(SELECT 1 FROM loans l WHERE l.customer_id=c.customer_id)
AND NOT EXISTS(SELECT 1 FROM loans l JOIN repayments r ON r.loan_id=l.loan_id
 WHERE l.customer_id=c.customer_id AND r.repayment_date>=DATEADD(DAY,-60,CAST(GETDATE() AS date)));

-- Q7 Loan, customer and branch details
SELECT l.loan_id,c.customer_name,b.branch_name,l.loan_amount,l.status
FROM loans l JOIN customers c ON c.customer_id=l.customer_id
JOIN branches b ON b.branch_id=l.branch_id;

-- Q8 All branches and any matching loans
SELECT b.branch_id,b.branch_name,l.loan_id,l.loan_amount
FROM branches b LEFT JOIN loans l ON l.branch_id=b.branch_id;

-- Q9 Branch maximum loan greater than bank-wide average of branch maximums
SELECT b.branch_id,b.branch_name,MAX(l.loan_amount) highest_loan
FROM branches b JOIN loans l ON l.branch_id=b.branch_id
GROUP BY b.branch_id,b.branch_name
HAVING MAX(l.loan_amount)>(SELECT AVG(x.highest_loan) FROM
 (SELECT MAX(loan_amount) highest_loan FROM loans GROUP BY branch_id) x);

-- Q10 Loans greater than ALL other loans in the same branch
SELECT l.loan_id,l.branch_id,l.loan_amount FROM loans l
WHERE l.loan_amount>ALL(SELECT x.loan_amount FROM loans x
 WHERE x.branch_id=l.branch_id AND x.loan_id<>l.loan_id);
