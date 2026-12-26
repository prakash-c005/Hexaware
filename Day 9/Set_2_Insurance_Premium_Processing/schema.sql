/* Set 2 - Insurance Premium Processing */
IF OBJECT_ID('dbo.PolicyStatusLog','U') IS NOT NULL DROP TABLE dbo.PolicyStatusLog;
IF OBJECT_ID('dbo.PolicyRenewalAudit','U') IS NOT NULL DROP TABLE dbo.PolicyRenewalAudit;
IF OBJECT_ID('dbo.Claims','U') IS NOT NULL DROP TABLE dbo.Claims;
IF OBJECT_ID('dbo.Policies','U') IS NOT NULL DROP TABLE dbo.Policies;
IF OBJECT_ID('dbo.InsuranceCustomers','U') IS NOT NULL DROP TABLE dbo.InsuranceCustomers;
GO
CREATE TABLE dbo.InsuranceCustomers(
 CustomerID INT IDENTITY(1,1) PRIMARY KEY,
 CustomerName NVARCHAR(100) NOT NULL,
 Email NVARCHAR(150) NOT NULL,
 Phone NVARCHAR(20) NULL,
 NationalID NVARCHAR(30) NULL -- sensitive: intentionally excluded from the view
);
CREATE TABLE dbo.Policies(
 PolicyID INT IDENTITY(2001,1) PRIMARY KEY,
 CustomerID INT NOT NULL REFERENCES dbo.InsuranceCustomers(CustomerID),
 AgentID INT NOT NULL,
 PolicyType NVARCHAR(40) NOT NULL,
 StartDate DATE NOT NULL,
 DueDate DATE NOT NULL,
 Premium DECIMAL(12,2) NOT NULL CHECK(Premium>=0),
 SumInsured DECIMAL(14,2) NOT NULL CHECK(SumInsured>0),
 PolicyStatus VARCHAR(20) NOT NULL CHECK(PolicyStatus IN ('Active','Lapsed','Cancelled')),
 NoClaimYears INT NOT NULL DEFAULT 0 CHECK(NoClaimYears>=0)
);
CREATE TABLE dbo.Claims(
 ClaimID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT NOT NULL REFERENCES dbo.Policies(PolicyID),
 ClaimStatus VARCHAR(20) NOT NULL CHECK(ClaimStatus IN ('Pending','Approved','Rejected','Closed'))
);
CREATE TABLE dbo.PolicyRenewalAudit(
 AuditID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT NOT NULL,
 OldPremium DECIMAL(12,2) NOT NULL,
 NewPremium DECIMAL(12,2) NOT NULL,
 AuditDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 ActionName VARCHAR(30) NOT NULL
);
CREATE TABLE dbo.PolicyStatusLog(
 LogID INT IDENTITY(1,1) PRIMARY KEY,
 PolicyID INT NOT NULL,
 OldStatus VARCHAR(20) NOT NULL,
 NewStatus VARCHAR(20) NOT NULL,
 ChangedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 Reason NVARCHAR(200) NOT NULL
);
INSERT dbo.InsuranceCustomers(CustomerName,Email,Phone,NationalID) VALUES
('Kavitha R','kavitha@example.com','9000000001','ID-SECRET-001'),
('Suresh M','suresh@example.com','9000000002','ID-SECRET-002');
INSERT dbo.Policies(CustomerID,AgentID,PolicyType,StartDate,DueDate,Premium,SumInsured,PolicyStatus,NoClaimYears)
VALUES
(1,501,'Health',DATEADD(YEAR,-1,CONVERT(date,GETDATE())),DATEADD(DAY,30,CONVERT(date,GETDATE())),12000,500000,'Active',3),
(2,501,'Vehicle',DATEADD(YEAR,-2,CONVERT(date,GETDATE())),DATEADD(DAY,-10,CONVERT(date,GETDATE())),8000,300000,'Active',0),
(1,502,'Life',DATEADD(YEAR,-3,CONVERT(date,GETDATE())),DATEADD(DAY,60,CONVERT(date,GETDATE())),15000,1000000,'Active',2);
INSERT dbo.Claims(PolicyID,ClaimStatus) VALUES (2001,'Closed'),(2002,'Pending');
GO
