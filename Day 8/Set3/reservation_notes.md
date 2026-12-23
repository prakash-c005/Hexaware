SET 3 - RETAIL INVENTORY RESERVATION NOTES

SQL transaction
- Begin a transaction before changing inventory.
- Decrement stock only when current stock is at least the requested quantity.
- Insert the order and its order lines in the same transaction.
- Commit only if all operations succeed.
- If stock is insufficient or an insert fails, rollback restores stock and removes
  any order/order-line inserts made in that transaction.

Correlated subquery
- The inner query calculates average stock for the outer product's category.
- The outer query returns products whose stock is below that category average.

CTE and ROW_NUMBER
- Aggregate units sold per product.
- ROW_NUMBER() PARTITION BY Category ranks products separately within each category.
- Filter row number <= 3 to return the top three products per category.
- A deterministic ProductId tie-breaker is included.

LEAD and LAG
- LAG(QuantitySold) returns the previous month's sales for the same product.
- LEAD(QuantitySold) returns the next month's sales.
- Month-on-month change = current month's quantity - previous month's quantity.
- The first month has no previous value, so the difference is NULL.

MongoDB transaction versus single-document atomicity
- If the inventory quantity is stored in one product document and only that document
  must be changed, a conditional update with $inc is atomic and is usually preferable.
- If reserving stock also requires coordinated writes to separate order, order-line,
  payment, or inventory documents, use a multi-document transaction when all-or-nothing
  consistency is required.
- Transactions add coordination and resource overhead; single-document atomic updates
  are simpler and more efficient when they satisfy the business requirement.
