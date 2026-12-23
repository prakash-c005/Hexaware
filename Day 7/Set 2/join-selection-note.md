# Set 2 – Bank Loan Portfolio

## Assumed schema
`branches(branch_id,branch_name,region)`, `customers(customer_id,customer_name)`, `loans(loan_id,customer_id,branch_id,loan_amount,status,instalments_due,instalments_paid)`, `repayments(repayment_id,loan_id,repayment_date,amount)`, `guarantors(guarantor_id,loan_id,customer_id)`.

## Join/subquery selection
| Q | Method | Why |
|---|---|---|
| 1 | WHERE | Filters loans with more than three unpaid instalments. |
| 2 | INNER JOIN + HAVING | Counts distinct branches per customer. |
| 3 | INNER JOIN | Matches guarantor customer IDs to borrower loan records. |
| 4 | LEFT JOIN + IS NULL | Finds branches without loans. |
| 5 | Correlated subquery | Calculates the comparison average for the outer row's branch. |
| 6 | EXISTS + NOT EXISTS | Requires a loan and excludes any repayment in the last 60 days. |
| 7 | INNER JOIN | Returns loans with matching customer and branch details. |
| 8 | LEFT JOIN | Retains branches even when no loan exists. |
| 9 | Nested subquery | Compares each branch maximum with the average of all branch maximums. |
| 10 | ALL | Tests whether a loan is greater than every other loan in its branch. |

## Correlated and uncorrelated subqueries
A correlated subquery references a column from its outer query. Q5 references `ce.branch_id` to calculate the average customer exposure in that branch. The derived query in Q9 calculates branch maximums independently and is uncorrelated.

## EXISTS / NOT EXISTS and MongoDB
Q6 uses EXISTS to require at least one loan and NOT EXISTS to exclude a repayment in the last 60 days. The MongoDB pipelines join loans with customer details, repayment histories, and the latest repayment per loan. The final pipeline sorts repayments newest-first and limits the joined result to one.

## Expected output
Results include overdue loans, customers borrowing across branches, guarantors who are borrowers, branches without loans, above-average customer exposures, customers without recent repayments, loan/customer/branch details, all branch-loan rows, branches with high maximum loans, and loans exceeding all other loans in their branch. Exact values depend on the supplied dataset.
