/* Cursor approach: one notification insert per low-balance prepaid subscriber. */
CREATE OR ALTER PROCEDURE dbo.usp_NotifyLowBalance_Cursor
AS
BEGIN
 SET NOCOUNT ON;
 DECLARE @SubscriberID INT,@Balance DECIMAL(10,2);
 DECLARE subscriber_cursor CURSOR LOCAL FAST_FORWARD FOR
  SELECT SubscriberID,Balance FROM dbo.Subscribers
  WHERE SubscriberType='Prepaid' AND Balance<50;
 BEGIN TRY
  BEGIN TRANSACTION;
  OPEN subscriber_cursor;
  FETCH NEXT FROM subscriber_cursor INTO @SubscriberID,@Balance;
  WHILE @@FETCH_STATUS=0
  BEGIN
   INSERT dbo.SubscriberNotifications(SubscriberID,Message)
    VALUES(@SubscriberID,CONCAT('Your prepaid balance is ',FORMAT(@Balance,'0.00'),
                                '. Please recharge soon.'));
   FETCH NEXT FROM subscriber_cursor INTO @SubscriberID,@Balance;
  END;
  CLOSE subscriber_cursor; DEALLOCATE subscriber_cursor;
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH
  IF CURSOR_STATUS('local','subscriber_cursor')>=0 CLOSE subscriber_cursor;
  IF CURSOR_STATUS('local','subscriber_cursor')>-3 DEALLOCATE subscriber_cursor;
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
GO
/* Set-based equivalent and simple elapsed-time comparison.
   Run each test against a fresh/cleared notification table for a fair comparison. */
CREATE OR ALTER PROCEDURE dbo.usp_NotifyLowBalance_SetBased
AS
BEGIN
 SET NOCOUNT ON;
 INSERT dbo.SubscriberNotifications(SubscriberID,Message)
 SELECT SubscriberID,CONCAT('Your prepaid balance is ',CONVERT(VARCHAR(20),Balance),
                            '. Please recharge soon.')
 FROM dbo.Subscribers
 WHERE SubscriberType='Prepaid' AND Balance<50;
END;
GO
-- Timing test: uncomment and execute each block separately after clearing rows.
-- DELETE FROM dbo.SubscriberNotifications;
-- DECLARE @Start DATETIME2=SYSDATETIME();
-- EXEC dbo.usp_NotifyLowBalance_Cursor;
-- SELECT DATEDIFF(MILLISECOND,@Start,SYSDATETIME()) AS CursorMilliseconds;
-- DELETE FROM dbo.SubscriberNotifications;
-- SET @Start=SYSDATETIME();
-- EXEC dbo.usp_NotifyLowBalance_SetBased;
-- SELECT DATEDIFF(MILLISECOND,@Start,SYSDATETIME()) AS SetBasedMilliseconds;
SELECT * FROM dbo.SubscriberNotifications;
GO
