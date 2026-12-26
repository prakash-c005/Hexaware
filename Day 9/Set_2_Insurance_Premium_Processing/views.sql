CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT p.PolicyID,p.PolicyType,p.DueDate,p.Premium,p.SumInsured,
       c.CustomerID,c.CustomerName,c.Email,c.Phone,p.AgentID
FROM dbo.Policies p
JOIN dbo.InsuranceCustomers c ON c.CustomerID=p.CustomerID
WHERE p.PolicyStatus='Active'
  AND p.DueDate >= CONVERT(date,GETDATE())
  AND p.DueDate < DATEADD(DAY,31,CONVERT(date,GETDATE()));
GO
SELECT * FROM dbo.vw_policy_due;
GO
