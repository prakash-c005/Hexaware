# Set 1 – Logistics Shipment Analysis

## Assumed schema
`hubs(hub_id,hub_name)`, `carriers(carrier_id,carrier_name)`, `customers(customer_id,customer_name)`, `employees(employee_id,employee_name,supervisor_id)`, `shipments(shipment_id,customer_id,carrier_id,origin_hub_id,destination_hub_id,expected_delivery_date,delivered_date,shipping_cost)`, `delivery_events(event_id,shipment_id,event_time,event_status)`.

## Join/subquery selection
| Q | Method | Why |
|---|---|---|
| 1 | INNER JOIN | Only shipments with a matching carrier are reported. |
| 2 | LEFT JOIN + IS NULL | Retains hubs and identifies those without outbound shipments. |
| 3 | Self LEFT JOIN | Relates employees to supervisors and keeps employees without supervisors. |
| 4 | FULL OUTER JOIN | Keeps matched and unmatched hub/shipment rows. |
| 5 | Multiple INNER JOINs | Retrieves matching customer and destination-hub details. |
| 6 | Nested NOT EXISTS | Finds customers for whom no destination hub is missing. |
| 7 | ANY | Compares carrier average delay with the overall benchmark. |
| 8 | ALL | Requires carrier average delay to exceed every hub average. |
| 9 | IN and INNER JOIN | Both identify customers with shipments; JOIN uses DISTINCT to remove duplicates. |
| 10 | Nested correlated subquery | Finds the greatest cost below each hub's maximum cost. |

## Subquery rewritten as a join
Q9 uses `IN (SELECT customer_id FROM shipments)` and an `INNER JOIN`. IN is compact for membership checks. JOIN is more convenient when columns from both tables are required; DISTINCT avoids duplicate customers where multiple shipments exist.

## ANY, ALL and MongoDB design
ANY is true when the comparison succeeds for at least one returned value; ALL requires it to succeed for every returned value. The three MongoDB pipelines join shipments to delivery events, customers to shipments, and carriers to shipment delay statistics. Embedding is preferable for small related data commonly read and updated with its parent. `$lookup` is suitable when related records are large, independently updated, or stored separately.

## Expected output
The SQL queries return delayed shipments and carrier names, hubs without outbound shipments, employee/supervisor pairs, all hub/shipment combinations, shipment/customer/destination details, customers who shipped to every hub, carrier delay comparisons, customers with shipments, and the second-highest shipping cost per hub. Exact values depend on the supplied dataset.
