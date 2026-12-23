# Set 3 – Retail Returns and Refunds

## Assumed schema
`products(product_id,product_name)`, `customers(customer_id,customer_name)`, `stores(store_id,store_name,region)`, `employees(employee_id,employee_name,manager_id)`, `sales(sale_id,customer_id,store_id)`, `sale_items(sale_item_id,sale_id,product_id,quantity)`, `returns(return_id,sale_item_id,return_date)`, `refunds(refund_id,return_id,refund_amount)`, `returns_feedback(feedback_id,return_id,feedback_text,rating)`.

## Join/subquery selection
| Q | Method | Why |
|---|---|---|
| 1 | CTE + LEFT JOIN | Calculates returned units against sold units and retains products with no returns for calculation. |
| 2 | INNER JOIN + LEFT JOIN/IS NULL | Finds customers with returns that have no matching refund. |
| 3 | INNER JOIN + nested aggregate | Finds store(s) whose refund total equals the highest store total. |
| 4 | Self LEFT JOIN | Relates employees to managers and retains employees without managers. |
| 5 | ANY | Refund total must exceed at least one other store total in the same region. |
| 6 | ALL | Refund total must exceed every other store total in the same region. |
| 7 | NOT IN and NOT EXISTS | Demonstrates NULL risk in NOT IN and corrects it with NOT EXISTS. |
| 8 | INNER JOIN | Returns only returns with matching feedback. |
| 9 | Nested correlated subquery | Compares each product's return count with the average product return count. |
| 10 | CTE + nested aggregate | Compares each customer's refund total with the overall customer average. |

## NOT IN and NULL
If a NOT IN subquery returns a NULL, SQL comparisons can evaluate to UNKNOWN, potentially causing no rows to be returned. NOT EXISTS checks for a matching row and avoids this NULL pitfall. The issue is visible only if `sales.customer_id` can contain NULL.

## ANY and ALL
ANY succeeds if the comparison is true for at least one subquery value. ALL succeeds only if it is true for every returned value. Both queries compare store refund totals only against other stores in the same region.

## Nested subqueries and MongoDB comparison
Q9 returns products whose return count is above the average return count. Q10 returns customers whose refund total is above the average across customers. The MongoDB pipelines use `$lookup` to join returns with feedback, join returns to sale items and products, and aggregate feedback by rating. SQL joins operate on relational tables; MongoDB `$lookup` joins collections at query time. Embedding can be preferable for small feedback data usually read with a return; separate collections plus `$lookup` suit independently managed or larger related data.

## Expected output
The queries return products with return rates above 10%; customers with returns but no refund; store(s) with highest refund value; employee/manager pairs; store refund comparisons within regions; customers absent from sales using NOT IN and NOT EXISTS; returns with feedback; products above average return count; and customers with above-average refunds. Exact values depend on the dataset.
