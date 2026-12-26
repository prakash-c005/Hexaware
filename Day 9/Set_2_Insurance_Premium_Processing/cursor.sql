CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_Cursor
AS
BEGIN
 SET NOCOUNT ON;
 DECLARE @PolicyID INT,@OldStatus VARCHAR(20);
 DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
  SELECT PolicyID,PolicyStatus FROM dbo.Policies
  WHERE DueDate<CONVERT(date,GETDATE()) AND PolicyStatus='Active'
    AND Premium>0;
 BEGIN TRY
  BEGIN TRANSACTION;
  OPEN policy_cursor;
  FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldStatus;
  WHILE @@FETCH_STATUS=0
  BEGIN
   UPDATE dbo.Policies SET PolicyStatus='Lapsed' WHERE PolicyID=@PolicyID;
   INSERT dbo.PolicyStatusLog(PolicyID,OldStatus,NewStatus,Reason)
    VALUES(@PolicyID,@OldStatus,'Lapsed','Premium renewal due date has passed.');
   FETCH NEXT FROM policy_cursor INTO @PolicyID,@OldStatus;
  END;
  CLOSE policy_cursor; DEALLOCATE policy_cursor;
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH
  IF CURSOR_STATUS('local','policy_cursor')>=0 CLOSE policy_cursor;
  IF CURSOR_STATUS('local','policy_cursor')>-3 DEALLOCATE policy_cursor;
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_SetBased
AS
BEGIN
 SET NOCOUNT ON;
 DECLARE @Changed TABLE(PolicyID INT,OldStatus VARCHAR(20));
 UPDATE dbo.Policies
  SET PolicyStatus='Lapsed'
  OUTPUT inserted.PolicyID,deleted.PolicyStatus INTO @Changed(PolicyID,OldStatus)
 WHERE DueDate<CONVERT(date,GETDATE()) AND PolicyStatus='Active' AND Premium>0;
 INSERT dbo.PolicyStatusLog(PolicyID,OldStatus,NewStatus,Reason)
 SELECT PolicyID,OldStatus,'Lapsed','Premium renewal due date has passed.'
 FROM @Changed;
END;
GO
-- EXEC dbo.usp_LapsePolicies_Cursor;
-- EXEC dbo.usp_LapsePolicies_SetBased;
SELECT * FROM dbo.PolicyStatusLog;
GO
