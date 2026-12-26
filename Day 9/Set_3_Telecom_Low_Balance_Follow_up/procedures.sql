CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft(@SubscriberID INT)
RETURNS INT
AS
BEGIN
 DECLARE @Days INT;
 SELECT @Days=CASE WHEN ValidityEndDate IS NULL THEN NULL
                   WHEN ValidityEndDate<CONVERT(date,GETDATE()) THEN 0
                   ELSE DATEDIFF(DAY,CONVERT(date,GETDATE()),ValidityEndDate) END
 FROM dbo.Subscribers WHERE SubscriberID=@SubscriberID;
 RETURN @Days;
END;
GO
CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges(@SubscriberID INT)
RETURNS TABLE
AS
RETURN
(
 SELECT TOP (5) RechargeID,SubscriberID,PlanID,RechargeAmount,RechargeDate,BalanceAfter
 FROM dbo.RechargeHistory
 WHERE SubscriberID=@SubscriberID
 ORDER BY RechargeDate DESC,RechargeID DESC
);
GO
CREATE OR ALTER PROCEDURE dbo.usp_Recharge
 @SubscriberID INT,
 @PlanID INT,
 @Amount DECIMAL(10,2),
 @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 SET @NewBalance=NULL;
 BEGIN TRY
  IF @Amount<=0 THROW 52001,'Recharge amount must be greater than zero.',1;
  BEGIN TRANSACTION;
  DECLARE @CurrentBalance DECIMAL(10,2),@PlanAmount DECIMAL(10,2),
          @ValidityDays INT,@IsActive BIT;
  SELECT @CurrentBalance=Balance FROM dbo.Subscribers WITH(UPDLOCK,HOLDLOCK)
   WHERE SubscriberID=@SubscriberID AND SubscriberType='Prepaid';
  IF @CurrentBalance IS NULL THROW 52002,'Prepaid subscriber does not exist.',1;
  SELECT @PlanAmount=RechargeAmount,@ValidityDays=ValidityDays,@IsActive=IsActive
   FROM dbo.RechargePlans WHERE PlanID=@PlanID;
  IF @PlanAmount IS NULL OR @IsActive=0 THROW 52003,'Plan does not exist or is inactive.',1;
  IF @Amount<>@PlanAmount THROW 52004,'Amount must match the selected plan amount.',1;

  SET @NewBalance=@CurrentBalance+@Amount;
  UPDATE dbo.Subscribers SET Balance=@NewBalance,PlanID=@PlanID,
    ValidityEndDate=DATEADD(DAY,@ValidityDays,CONVERT(date,GETDATE()))
   WHERE SubscriberID=@SubscriberID;
  INSERT dbo.RechargeHistory(SubscriberID,PlanID,RechargeAmount,BalanceAfter)
   VALUES(@SubscriberID,@PlanID,@Amount,@NewBalance);
  COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  SET @NewBalance=NULL;
  THROW;
 END CATCH
END;
GO
SELECT SubscriberID,dbo.fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft
FROM dbo.Subscribers WHERE SubscriberType='Prepaid';
SELECT * FROM dbo.fn_LastFiveRecharges(3001);
-- DECLARE @Balance DECIMAL(10,2);
-- EXEC dbo.usp_Recharge 3001,1,199,@Balance OUTPUT;
-- SELECT @Balance AS NewBalance;
GO
