CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT SubscriberID,SubscriberName,PhoneNumber,Balance,PlanID,ValidityEndDate
FROM dbo.Subscribers
WHERE SubscriberType='Prepaid'
WITH CHECK OPTION;
GO
CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT s.SubscriberID,s.SubscriberName,COUNT(r.RechargeID) AS RechargeCount,
       COALESCE(SUM(r.RechargeAmount),0) AS TotalRecharged,
       MAX(r.RechargeDate) AS LastRechargeDate
FROM dbo.Subscribers s
LEFT JOIN dbo.RechargeHistory r ON r.SubscriberID=s.SubscriberID
GROUP BY s.SubscriberID,s.SubscriberName;
GO
-- The WHERE clause in vw_prepaid_subscribers hides postpaid rows.
SELECT * FROM dbo.vw_prepaid_subscribers;
SELECT * FROM dbo.vw_recharge_summary;
GO
