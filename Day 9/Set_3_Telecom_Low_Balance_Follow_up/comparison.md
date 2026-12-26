# Cursor versus Set-Based Processing

## Objective
The Day 9 tasks use cursors to process qualifying rows one at a time and then replace the same work with set-based SQL statements.

## Comparison

| Aspect | Cursor | Set-based statement |
|---|---|---|
| Processing | Fetches and handles one row per iteration | Handles all qualifying rows in one statement |
| Execution overhead | Higher due to cursor declaration, fetch and loop operations | Usually lower because the database engine can optimize the complete operation |
| Readability | Useful when each row needs a distinct procedural workflow | Concise for uniform updates/inserts |
| Scalability | Can become slow as the row count increases | Generally scales better for bulk work |
| Error handling | Errors can be handled during iteration, but partial work must be considered | A transaction can make the whole statement atomic |
| Appropriate use | Row-by-row logic that cannot reasonably be expressed relationally | Bulk updates, inserts, deletes and calculations |

## Assignment implementations
- **Set 1:** cursor and set-based procedures both create one follow-up for each pending order older than three days. A `NOT EXISTS` check prevents duplicate follow-ups.
- **Set 2:** both approaches change overdue active policies to `Lapsed` and write an audit/log row. The set-based version uses `UPDATE ... OUTPUT` to capture the changed rows for logging.
- **Set 3:** both approaches insert a low-balance notification for every prepaid subscriber with a balance below 50. The script includes a millisecond timing harness.

## Expected observation
For uniform operations over multiple rows, the set-based version is generally faster and simpler. Actual timings depend on row count, indexes, server load, caching and hardware. The timing script deliberately does not claim a fixed result; execute both methods against equivalent data and record the measured values.

## SQL Server view and MongoDB view
A SQL Server view is a stored, named SELECT definition exposed like a table. Some simple SQL Server views are updatable; `WITH CHECK OPTION` prevents changes through the view from making a row no longer satisfy its filter. MongoDB `db.createView()` defines a read-only view using an aggregation pipeline. It is useful for filtering, grouping and projecting documents without duplicating the source collection.
