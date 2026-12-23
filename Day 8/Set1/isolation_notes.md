SET 1 - ISOLATION LEVELS

READ COMMITTED
- SQL Server's usual default isolation level.
- A transaction cannot read another transaction's uncommitted changes (dirty reads are prevented).
- With traditional locking READ COMMITTED, a reader can wait while a writer holds an incompatible lock.
- Shared locks are generally released after each statement, so a later statement may see newer committed data.

SNAPSHOT
- Must be enabled for the database:
  ALTER DATABASE BankFundsTransferDB SET ALLOW_SNAPSHOT_ISOLATION ON;
- A transaction reads row versions representing data committed when its transaction began.
- A reader usually does not block a writer and a writer usually does not block a snapshot reader.
- Update conflicts can occur if concurrent transactions try to modify the same data.

TWO-SESSION DEMONSTRATION
First enable snapshot isolation (run once, outside a transaction):
  ALTER DATABASE BankFundsTransferDB SET ALLOW_SNAPSHOT_ISOLATION ON;

Session 1:
  USE BankFundsTransferDB;
  BEGIN TRAN;
  UPDATE dbo.Accounts SET Balance = Balance - 100
  WHERE AccountId = 101;
  -- Leave the transaction open temporarily.

Session 2, READ COMMITTED:
  USE BankFundsTransferDB;
  SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
  SELECT Balance FROM dbo.Accounts WHERE AccountId = 101;
  -- Under lock-based READ COMMITTED this SELECT waits for Session 1.

End Session 1:
  ROLLBACK; -- or COMMIT, then observe Session 2.

Repeat with Session 1 holding an uncommitted update. Session 2:
  SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
  BEGIN TRAN;
  SELECT Balance FROM dbo.Accounts WHERE AccountId = 101;
  COMMIT;
  -- Snapshot reads the last committed version and normally does not wait.

MongoDB equivalent
- Start a session and use session.withTransaction().
- Read sender/receiver, debit sender, credit receiver, and insert the transfer record,
  passing { session } to every operation.
- Commit occurs if callback succeeds; an error aborts the transaction.
- MongoDB multi-document transactions require a replica set or sharded cluster.

Cost of MongoDB transactions
- Additional transaction coordination, memory and processing overhead.
- Longer-running transactions retain resources and can increase contention.
- Transactions may need retries for transient transaction/write-conflict errors.
- For a single-document update, MongoDB's single-document atomicity is simpler and cheaper.
