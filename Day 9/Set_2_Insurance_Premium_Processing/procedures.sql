CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(@BasePremium DECIMAL(12,2),@NoClaimYears INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Discount DECIMAL(5,4)=CASE
        WHEN @NoClaimYears>=5 THEN 0.20
        WHEN @NoClaimYears>=3 THEN 0.15
        WHEN @NoClaimYears>=1 THEN 0.10
        ELSE 0.00 END;
    RETURN ROUND(@BasePremium*(1-@Discount),2);
END;
GO
CREATE OR ALTER FUNCTION dbo.fn_AgentRenewalQuotes(@AgentID INT)
RETURNS TABLE
AS
RETURN
(
 SELECT p.PolicyID,p.CustomerID,c.CustomerName,p.AgentID,p.DueDate,p.Premium AS CurrentPremium,
        dbo.fn_PremiumWithNoClaimDiscount(p.Premium,p.NoClaimYears) AS ProposedPremium
 FROM dbo.Policies p JOIN dbo.InsuranceCustomers c ON c.CustomerID=p.CustomerID
 WHERE p.AgentID=@AgentID AND p.PolicyStatus='Active'
);
GO
CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
 @PolicyID INT
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 BEGIN TRY
  BEGIN TRANSACTION;
  DECLARE @Status VARCHAR(20),@OldPremium DECIMAL(12,2),@NewPremium DECIMAL(12,2),
          @NoClaimYears INT;
  SELECT @Status=PolicyStatus,@OldPremium=Premium,@NoClaimYears=NoClaimYears
  FROM dbo.Policies WITH(UPDLOCK,HOLDLOCK) WHERE PolicyID=@PolicyID;
  IF @Status IS NULL THROW 51001,'Policy does not exist.',1;
  IF @Status<>'Active' THROW 51002,'Only active policies can be renewed.',1;
  IF EXISTS(SELECT 1 FROM dbo.Claims WHERE PolicyID=@PolicyID AND ClaimStatus='Pending')
      THROW 51003,'Policy has a pending claim and cannot be renewed.',1;

  SET @NewPremium=dbo.fn_PremiumWithNoClaimDiscount(@OldPremium,@NoClaimYears);
  UPDATE dbo.Policies
    SET Premium=@NewPremium,DueDate=DATEADD(YEAR,1,DueDate)
    WHERE PolicyID=@PolicyID;
  INSERT dbo.PolicyRenewalAudit(PolicyID,OldPremium,NewPremium,ActionName)
    VALUES(@PolicyID,@OldPremium,@NewPremium,'Renewal');
  COMMIT TRANSACTION;
  SELECT @PolicyID AS PolicyID,@OldPremium AS OldPremium,@NewPremium AS NewPremium;
 END TRY
 BEGIN CATCH
  IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
GO
-- Function = reusable calculation/query; procedure = validates and changes policy + audit atomically.
SELECT dbo.fn_PremiumWithNoClaimDiscount(12000,3) AS DiscountedPremium;
SELECT * FROM dbo.fn_AgentRenewalQuotes(501);
-- EXEC dbo.usp_RenewPolicy @PolicyID=2001;
GO
