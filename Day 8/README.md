HEXaware Day 8 Assignment - CTEs, Window Functions and Transactions
Track: Python Track | SQL Server 2025 and MongoDB 8.0

CONTENTS
SET 1 - Bank Funds Transfer
  Set1/transfer.sql
  Set1/statement_cte.sql
  Set1/transaction.js
  Set1/isolation_notes.txt

SET 2 - Airline Seat Booking
  Set2/booking_transaction.sql
  Set2/ranking_report.sql
  Set2/booking_txn.js
  Set2/booking_notes.txt

SET 3 - Retail Inventory Reservation
  Set3/reservation.sql
  Set3/rank_report.sql
  Set3/stock_update.js
  Set3/reservation_notes.txt

HOW TO USE
1. Run each SQL file in SSMS. The scripts create their own databases and sample tables.
2. Run MongoDB scripts with Node.js after installing the MongoDB driver:
      npm init -y
      npm install mongodb
      node transaction.js
   For Set 1 and Set 2, MongoDB must run as a replica set or sharded cluster.
3. MongoDB examples use localhost:27017 and a replica set named rs0. Change the URI if your setup differs.
4. Scripts are designed as learning/demo examples. Run against a local practice database, not a production system.

IMPORTANT
- SQL Server syntax is used throughout the SQL files.
- The two-session isolation demonstration is documented in Set1/isolation_notes.txt.
- The SQL sample data is reset by dropping/recreating the named practice database. Back up or rename an existing database first if it contains data you need.
