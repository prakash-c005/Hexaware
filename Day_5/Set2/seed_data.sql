USE BankDB;
GO
INSERT INTO Branch (BranchName) VALUES ('RS Puram'),('Peelamedu');
INSERT INTO Manager (ManagerName,BranchID) VALUES ('Kumar',1),('Divya',2);
INSERT INTO Customer (CustomerName,Address) VALUES ('Asha','Coimbatore'),('Ravi','Salem'),('Meena','Erode'),('John','Madurai');
INSERT INTO Account (AccountNo,AccountType,ManagerID,Balance,OpenedDate) VALUES
('AC00000001','Savings',1,75000,'2026-07-10'),('AC00000002','Current',1,120000,'2026-08-15'),
('AC00000003','Savings',2,8000,'2026-09-20'),('AC00000004','Current',2,-2000,'2026-10-05'),('AC00000005','Savings',2,90000,'2026-11-12');
INSERT INTO AccountHolder VALUES (101,1),(102,2),(103,3),(104,4),(101,5),(102,5);
INSERT INTO Txn (AccountID,Description) VALUES (1,'Cash deposit'),(2,'NEFT out');
GO
UPDATE Account SET Balance = Balance + 5000 WHERE AccountNo = 'AC00000003';
DELETE FROM AccountHolder WHERE CustomerID = 102 AND AccountID = 5;
GO
-- Accounts opened in the previous calendar quarter, above a threshold
DECLARE @start DATE = DATEADD(QUARTER, DATEDIFF(QUARTER, 0, GETDATE()) - 1, 0);
DECLARE @end DATE = DATEADD(DAY, -1, DATEADD(QUARTER, 1, @start));
SELECT AccountNo, AccountType, Balance, OpenedDate FROM Account
WHERE OpenedDate BETWEEN @start AND @end
  AND Balance > 10000
  AND (AccountType = 'Savings' OR AccountType = 'Current')
  AND ManagerID IN (1,2);
GO
-- DELETE vs TRUNCATE vs DROP, each rolled back
CREATE TABLE T (ID INT IDENTITY, V CHAR(1));
INSERT INTO T (V) VALUES ('a'),('b'),('c');
BEGIN TRAN; DELETE FROM T; INSERT INTO T (V) VALUES ('d'); SELECT 'DELETE' AS Test, * FROM T; ROLLBACK;  -- ID = 4
SELECT 'after rollback' AS Test, * FROM T;
DROP TABLE T;
GO
CREATE TABLE T (ID INT IDENTITY, V CHAR(1));
INSERT INTO T (V) VALUES ('a'),('b'),('c');
BEGIN TRAN; TRUNCATE TABLE T; INSERT INTO T (V) VALUES ('d'); SELECT 'TRUNCATE' AS Test, * FROM T; ROLLBACK; -- ID = 1
SELECT 'after rollback' AS Test, * FROM T;
BEGIN TRAN; DROP TABLE T; SELECT OBJECT_ID('T') AS AfterDrop; ROLLBACK;  -- NULL
SELECT 'after rollback' AS Test, * FROM T;
DROP TABLE T;
GO
