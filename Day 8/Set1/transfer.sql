-- SET 1: BANK FUNDS TRANSFER
-- SQL Server 2025
IF DB_ID('BankFundsTransferDB') IS NULL
    CREATE DATABASE BankFundsTransferDB;
GO
USE BankFundsTransferDB;
GO

DROP TABLE IF EXISTS dbo.Transactions;
DROP TABLE IF EXISTS dbo.Accounts;
GO

CREATE TABLE dbo.Accounts
(
    AccountId INT PRIMARY KEY,
    AccountHolder VARCHAR(100) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0),
    AccountStatus VARCHAR(20) NOT NULL
        CHECK (AccountStatus IN ('ACTIVE', 'INACTIVE'))
);

CREATE TABLE dbo.Transactions
(
    TransactionId INT IDENTITY(1,1) PRIMARY KEY,
    FromAccount INT NOT NULL,
    ToAccount INT NOT NULL,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TransactionType VARCHAR(30) NOT NULL
);
GO

INSERT INTO dbo.Accounts VALUES
(101, 'Arun', 10000.00, 'ACTIVE'),
(102, 'Prakash', 5000.00, 'ACTIVE'),
(103, 'Kumar', 2000.00, 'INACTIVE');
GO

-- TASK 1: Validated transfer with TRY/CATCH, THROW, COMMIT and ROLLBACK.
DECLARE @FromAccount INT = 101,
        @ToAccount INT = 102,
        @Amount DECIMAL(12,2) = 1000.00,
        @FromBalance DECIMAL(12,2),
        @FromStatus VARCHAR(20),
        @ToStatus VARCHAR(20);

BEGIN TRY
    BEGIN TRAN;

    SELECT @FromBalance = Balance, @FromStatus = AccountStatus
    FROM dbo.Accounts WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountId = @FromAccount;

    SELECT @ToStatus = AccountStatus
    FROM dbo.Accounts WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountId = @ToAccount;

    IF @Amount <= 0
        THROW 51001, 'Transfer amount must be positive.', 1;
    IF @FromAccount = @ToAccount
        THROW 51002, 'Source and destination accounts must differ.', 1;
    IF @FromBalance IS NULL OR @ToStatus IS NULL
        THROW 51003, 'One or both accounts do not exist.', 1;
    IF @FromStatus <> 'ACTIVE' OR @ToStatus <> 'ACTIVE'
        THROW 51004, 'Both accounts must be active.', 1;
    IF @FromBalance < @Amount
        THROW 51005, 'Insufficient balance.', 1;

    UPDATE dbo.Accounts
    SET Balance = Balance - @Amount
    WHERE AccountId = @FromAccount;

    UPDATE dbo.Accounts
    SET Balance = Balance + @Amount
    WHERE AccountId = @ToAccount;

    INSERT INTO dbo.Transactions
        (FromAccount, ToAccount, Amount, TransactionType)
    VALUES
        (@FromAccount, @ToAccount, @Amount, 'TRANSFER');

    COMMIT TRAN;
    PRINT 'Transfer completed successfully.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Transfer failed: ', ERROR_MESSAGE());
END CATCH;
GO

-- TASK 2: Deliberate failure after debit. Run this block separately/repeatedly.
-- The sender's balance must be unchanged after rollback.
DECLARE @FailureFrom INT = 101, @FailureTo INT = 102,
        @FailureAmount DECIMAL(12,2) = 500.00;

SELECT 'Before deliberate failure' AS Evidence,
       AccountId, Balance
FROM dbo.Accounts
WHERE AccountId IN (@FailureFrom, @FailureTo);

BEGIN TRY
    BEGIN TRAN;

    UPDATE dbo.Accounts
    SET Balance = Balance - @FailureAmount
    WHERE AccountId = @FailureFrom;

    PRINT 'Debit executed inside the uncommitted transaction.';
    THROW 51010, 'Deliberate failure after debit for rollback demonstration.', 1;

    UPDATE dbo.Accounts
    SET Balance = Balance + @FailureAmount
    WHERE AccountId = @FailureTo;

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Expected demonstration error: ', ERROR_MESSAGE());
END CATCH;

SELECT 'After deliberate failure - balances should match before' AS Evidence,
       AccountId, Balance
FROM dbo.Accounts
WHERE AccountId IN (@FailureFrom, @FailureTo);
GO

-- TASK 3: Savepoint. Transfer remains; fee posting is rolled back.
DECLARE @FeeFrom INT = 101, @FeeTo INT = 102,
        @TransferAmount DECIMAL(12,2) = 500.00,
        @Fee DECIMAL(12,2) = 25.00,
        @FeeBalance DECIMAL(12,2);

BEGIN TRY
    BEGIN TRAN;

    SELECT @FeeBalance = Balance
    FROM dbo.Accounts WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountId = @FeeFrom;

    IF @FeeBalance IS NULL OR @FeeBalance < @TransferAmount
        THROW 51020, 'Insufficient balance for transfer.', 1;

    UPDATE dbo.Accounts
    SET Balance = Balance - @TransferAmount
    WHERE AccountId = @FeeFrom;

    UPDATE dbo.Accounts
    SET Balance = Balance + @TransferAmount
    WHERE AccountId = @FeeTo;

    INSERT INTO dbo.Transactions
        (FromAccount, ToAccount, Amount, TransactionType)
    VALUES (@FeeFrom, @FeeTo, @TransferAmount, 'TRANSFER');

    SAVE TRANSACTION FeePosting;

    BEGIN TRY
        UPDATE dbo.Accounts
        SET Balance = Balance - @Fee
        WHERE AccountId = @FeeFrom;

        -- Simulated fee-system failure.
        THROW 51021, 'Simulated fee-posting failure.', 1;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() = 1
            ROLLBACK TRANSACTION FeePosting;
        ELSE
            THROW; -- An uncommittable transaction cannot roll back to a savepoint.
        PRINT CONCAT('Fee step rolled back: ', ERROR_MESSAGE());
    END CATCH;

    COMMIT TRAN;
    PRINT 'Transfer committed; fee was not charged.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Main transfer failed: ', ERROR_MESSAGE());
END CATCH;
GO

SELECT * FROM dbo.Accounts ORDER BY AccountId;
SELECT * FROM dbo.Transactions ORDER BY TransactionId;
