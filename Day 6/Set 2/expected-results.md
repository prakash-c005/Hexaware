# Set 2 – Insurance Policy Reporting

## Assumed schema
The SQL solution assumes:
- `customers(customer_id, customer_name, date_of_birth)`
- `policies(policy_id, customer_id, product_id, agent_id, start_date, end_date, premium, status, policy_number)`
- `products(product_id, product_name)`
- `claims(claim_id, policy_id, claim_amount, claim_date, status)`
- `agents(agent_id, agent_name)`

The examples use `status = 'Active'`. Change this value if the trainer's database uses a different status label.

## Expected results

| Query | Purpose | Expected result columns / behaviour |
|---|---|---|
| 1 | Identify policies expiring within the next 30 days. | Policy ID, customer ID, expiry date and days remaining; dates from today through the next 30 days. |
| 2 | Calculate premium collected per product. | Product ID, product name and total premium for active policies. |
| 3 | Find customers holding multiple active policies. | Customer ID, name and active policy count; count greater than one. |
| 4 | Calculate claim ratio per product. | Product name, total claim amount, total premium and claim ratio percentage. |
| 5 | Find policies with no associated claims. | Policy and customer/product identifiers and policy dates. |
| 6 | Compare average premium across age bands. | Age band and average premium; bands are Below 30, 30–44, 45–59 and 60 and above. |
| 7 | Count newly started policies by month. | Year, month and number of policies started in that month. |
| 8 | Rank agents by premium. | Agent ID, agent name and total premium; maximum five agents. |

## Date, CASE and string functions
`DATEADD` calculates the 30-day expiry window; `DATEDIFF` calculates days until expiry and policy age; `CASE` assigns age bands and due-date status; `CONCAT` and `RIGHT` mask policy numbers by displaying only their final four characters.

## WHERE versus HAVING
`WHERE` filters individual rows before grouping. In the active-policy example, `WHERE status = 'Active'` removes non-active policies before counting. `HAVING COUNT(*) > 1` filters the grouped customer results and returns only customers with more than one active policy.

## MongoDB pipelines
`reports.js` contains pipelines for claims per status, average settlement time and the top three damage categories. The assumed `claimsNotes` collection has `status`, numeric `settlementDays` and `damageCategory` fields. `$match` filters usable documents, `$group` calculates counts/averages, and `$sort` orders the results.

## Note
The assignment does not provide table/collection definitions or sample data. Exact numeric results depend on the trainer's dataset. Confirm the assumed column names and status values before execution.
