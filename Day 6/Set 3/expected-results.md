# Set 3 – Telecom Usage and Billing Reporting

## Assumed schema
The SQL solution assumes:
- `subscribers(subscriber_id, subscriber_name, circle, plan_id)`
- `plans(plan_id, plan_name, data_limit_mb)`
- `call_records(call_id, subscriber_id, call_date, duration_seconds, data_used_mb)`
- `invoices(invoice_id, subscriber_id, invoice_number, invoice_date, due_date, amount, paid_date)`

The example treats call duration as seconds and data usage/plan limits as MB. Confirm units in the trainer's database.

## Expected results

| Query | Purpose | Expected result columns / behaviour |
|---|---|---|
| 1 | Calculate total call minutes for each plan. | Plan ID, plan name and total minutes, converting seconds to minutes. |
| 2 | Find subscribers whose recorded data usage exceeds their plan limit. | Subscriber details, plan, limit and total data used; only totals above the limit. |
| 3 | Summarise invoice revenue by month. | Year, month and monthly invoice amount. |
| 4 | Find unpaid invoices more than 15 days past due. | Invoice details, due date, overdue days and amount. |
| 5 | Find subscribers without call/usage records. | Subscriber ID and name for subscribers with no matching record. |
| 6 | Calculate average revenue per user (ARPU) by circle. | Circle and total invoice amount divided by distinct subscriber count. |
| 7 | Measure plan popularity. | Plan ID, plan name and subscriber count, including plans with zero subscribers. |
| 8 | Identify the ten subscribers with the highest data usage. | Subscriber ID, name and total data used; maximum ten rows. |

## String and date functions
`CONCAT` and `RIGHT` create a standard invoice display number. `FORMAT` displays invoice and due dates in a readable format. `DATEDIFF` calculates overdue days. `CASE` labels invoices as Paid, Overdue or Not yet due.

## NULL effect on SUM and AVG
`SUM(column)` and `AVG(column)` ignore NULL values. `COALESCE(data_used_mb, 0)` replaces NULL with zero before aggregation. Therefore, the aggregate values may differ when NULL is treated as zero, especially for AVG. The final SQL query displays both behaviours side by side.

## MongoDB pipelines
`reports.js` contains pipelines for hourly usage, average session length and the busiest cell tower. The assumed `usageEvents` collection contains `eventTime` as a BSON Date, numeric `sessionDurationSeconds`, `cellTowerId` and numeric `dataUsedMb`. The busiest tower is defined as the tower with the greatest number of usage events.

## Note
The assignment does not provide table/collection definitions or sample data. Exact numeric results depend on the trainer's dataset. Confirm table names, field names and units before execution.
