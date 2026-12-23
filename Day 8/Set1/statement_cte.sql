-- SET 1 TASK 4: Monthly statement using CTE, ROW_NUMBER and LAG.
USE BankFundsTransferDB;
GO

-- The sample account opening balances correspond to the initial balances
-- in transfer.sql. For a real ledger, store opening balances separately.
DECLARE @StartDate DATETIME2 = '2026-12-01',
        @EndDate DATETIME2 = '2027-01-01';

;WITH OpeningBalances AS
(
    SELECT AccountId,
           CAST(CASE AccountId WHEN 101 THEN 10000.00
                               WHEN 102 THEN 5000.00
                               WHEN 103 THEN 2000.00 END AS DECIMAL(12,2))
               AS OpeningBalance
    FROM dbo.Accounts
),
Ledger AS
(
    SELECT TransactionId, FromAccount AS AccountId,
           TransactionDate, -Amount AS AmountChange
    FROM dbo.Transactions
    WHERE TransactionDate >= @StartDate
      AND TransactionDate < @EndDate

    UNION ALL

    SELECT TransactionId, ToAccount AS AccountId,
           TransactionDate, Amount AS AmountChange
    FROM dbo.Transactions
    WHERE TransactionDate >= @StartDate
      AND TransactionDate < @EndDate
),
RunningBalances AS
(
    SELECT L.AccountId, L.TransactionId, L.TransactionDate,
           L.AmountChange, O.OpeningBalance,
           O.OpeningBalance
             + SUM(L.AmountChange) OVER
               (PARTITION BY L.AccountId
                ORDER BY L.TransactionDate, L.TransactionId, L.AmountChange
                ROWS UNBOUNDED PRECEDING) AS CurrentBalance
    FROM Ledger AS L
    JOIN OpeningBalances AS O ON O.AccountId = L.AccountId
),
Statement AS
(
    SELECT AccountId, TransactionId, TransactionDate, AmountChange,
           CurrentBalance,
           ROW_NUMBER() OVER
             (PARTITION BY AccountId
              ORDER BY TransactionDate, TransactionId, AmountChange) AS RowNumber,
           LAG(CurrentBalance) OVER
             (PARTITION BY AccountId
              ORDER BY TransactionDate, TransactionId, AmountChange) AS PreviousBalance,
           OpeningBalance
    FROM RunningBalances
)
SELECT AccountId, TransactionId, TransactionDate, AmountChange,
       COALESCE(PreviousBalance, OpeningBalance) AS PreviousBalance,
       CurrentBalance, RowNumber
FROM Statement
ORDER BY AccountId, RowNumber;
GO
