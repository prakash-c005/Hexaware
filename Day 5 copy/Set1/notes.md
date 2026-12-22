# Set 1: Retail Inventory

## Anomalies in the single sheet
- Insert: a new supplier or warehouse cannot be recorded until it has a product.
- Update: a supplier's phone repeats on many rows; missing one leaves two different numbers.
- Delete: removing a supplier's last product also loses the supplier's details.

## Normalisation (assumes one supplier and one reorder level per product)
- 1NF: one value per cell; key is (SKU, warehouse).
- 2NF: name, category, supplier and reorder level depend on SKU only, so they move to Product. Quantity stays in Stock.
- 3NF: SKU -> supplier -> phone is transitive, so Supplier is separate. Category and Warehouse become lookup tables.

## What goes to MongoDB
- Product reviews: free text whose fields vary from review to review.
- Search activity: high-volume, append-only events with changing attributes.

## Operations compared
| Operation | SQL Server | MongoDB |
|---|---|---|
| Create | CREATE TABLE | createCollection |
| Insert | INSERT | insertMany |
| Read | SELECT ... WHERE | find |
| Update | UPDATE ... WHERE | updateOne |
| Delete | DELETE ... WHERE | deleteOne |
| Validate | CHECK, FK, NOT NULL | $jsonSchema |
