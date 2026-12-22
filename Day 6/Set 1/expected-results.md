# Set 1 – Retail Sales Reporting

## Assumed schema
The SQL solution assumes `customers(customer_id, customer_name, city)`, `orders(order_id, customer_id, order_date, payment_id)`, `order_items(order_item_id, order_id, product_id, quantity, unit_price)`, `products(product_id, product_name, category)` and `payments(payment_id, order_id, payment_date, amount)`. Rename columns to match the database provided by the trainer. Revenue = quantity × unit price.

## Expected results

| Query | Purpose | Expected result columns / behaviour |
|---|---|---|
| 1 | Find the five products generating the highest revenue. | Product ID, product name and total revenue, sorted highest first; maximum five rows. |
| 2 | Summarise sales by calendar month. | Year, month number, formatted month and monthly sales, ordered chronologically. |
| 3 | Find customers who placed more than three orders. | Customer ID, uppercase customer name and order count; only counts greater than 3. |
| 4 | Compare average order basket value by city. | City and average basket value; one row per city with orders. |
| 5 | Find orders with no matching payment. | Order ID, customer ID and order date; only orders without a payment record. |
| 6 | Find customers who have never ordered. | Customer ID, name and city; customers with no matching order. |
| 7 | Calculate each product category's share of total revenue. | Category, category revenue and percentage share. Shares total approximately 100%, subject to rounding. |
| 8 | Find the calendar day with the highest sales. | Sales date and daily sales for the highest-revenue day. `TOP (1)` returns one day. |

## Required function examples
`UPPER` converts a customer name to uppercase; `CONCAT` combines the customer name and city; `DATEDIFF` calculates days since an order; `FORMAT` displays a readable date; `ROUND` limits monetary values to two decimal places.

## NULL behaviour
- `COUNT(*)` counts all rows, including rows where joined payment columns are NULL.
- `COUNT(payment_id)` counts only rows with a non-NULL payment ID.
- `AVG(amount)` ignores NULL amount values; it averages only non-NULL amounts.
For example, if three orders are returned by a LEFT JOIN and only two have payments, `COUNT(*)` is 3 while `COUNT(payment_id)` is 2. AVG uses the two available payment amounts.

## MongoDB pipelines
`reports.js` contains three pipelines: month-wise sales, top five products by revenue, and average basket value per city. The assumed `orders` documents contain an `items` array with product ID/name, quantity and unit price. The pipelines use `$unwind` where item-level rows are required, `$group` for aggregation, and `$sort` for ordering.

## Note
The assignment does not provide table definitions or sample data. Therefore, exact numeric output cannot be stated reliably until the queries are run against the trainer's dataset. The result descriptions above document the expected shape and filtering behaviour.
