# Hexaware – Day 9: Views, Stored Procedures, Functions and Cursors

**Track:** Python Track – Day 9 Assignment  
**Database platforms:** SQL Server 2025 and MongoDB 8.0

This submission contains all three assignment sets from the supplied Day 9 brief.

## Folder structure

- `Set_1_Retail_Order_Fulfilment/`
- `Set_2_Insurance_Premium_Processing/`
- `Set_3_Telecom_Low_Balance_Follow_up/`

Each set contains:
- `schema.sql` – creates the tables and sample records required by the solution.
- `views.sql` – creates the requested SQL Server views.
- `procedures.sql` – creates stored procedures and functions.
- `cursor.sql` – cursor implementation and set-based equivalent.
- `mongo_view.js` – MongoDB 8.0 view creation and sample query.
- `comparison.md` – cursor versus set-based explanation.

## Execution order

For each set, use a separate test database in SQL Server Management Studio and run:

1. `schema.sql`
2. `views.sql`
3. `procedures.sql`
4. `cursor.sql`

Run that set's `mongo_view.js` separately in `mongosh` (MongoDB 8.0).

The schema scripts intentionally drop and recreate the assignment tables. **Use a practice database; do not run them against production data.** The procedure calls that modify data are commented out in the scripts so that setup and object creation can be reviewed safely first. Uncomment and execute the examples when ready to test.

## Notes

- Names, columns and sample data are defined in the included schema scripts because the assignment brief does not provide a pre-existing database schema.
- Set 1 uses a simplified one-product-per-order procedure input to demonstrate parameter validation, stock locking, order and order-line insertion, stock deduction and transaction handling.
- Set 2 uses a configurable no-claim discount rule: 10% for 1–2 years, 15% for 3–4 years and 20% for 5 or more years.
- Set 3 validates that the recharge amount exactly matches the selected active plan.
- Cursor and set-based timing depends on the data volume and SQL Server environment. No fabricated benchmark values are included.
