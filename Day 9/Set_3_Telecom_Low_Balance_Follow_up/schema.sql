/* Set 3 - Telecom Low-Balance Follow-up */
IF OBJECT_ID('dbo.SubscriberNotifications','U') IS NOT NULL DROP TABLE dbo.SubscriberNotifications;
IF OBJECT_ID('dbo.RechargeHistory','U') IS NOT NULL DROP TABLE dbo.RechargeHistory;
IF OBJECT_ID('dbo.Subscribers','U') IS NOT NULL DROP TABLE dbo.Subscribers;
IF OBJECT_ID('dbo.RechargePlans','U') IS NOT NULL DROP TABLE dbo.RechargePlans;
GO
CREATE TABLE dbo.RechargePlans(
 PlanID INT PRIMARY KEY,
 PlanName NVARCHAR(80) NOT NULL,
 RechargeAmount DECIMAL(10,2) NOT NULL CHECK(RechargeAmount>0),
 ValidityDays INT NOT NULL CHECK(ValidityDays>0),
 IsActive BIT NOT NULL DEFAULT 1
);
CREATE TABLE dbo.Subscribers(
 SubscriberID INT IDENTITY(3001,1) PRIMARY KEY,
 SubscriberName NVARCHAR(100) NOT NULL,
 PhoneNumber VARCHAR(15) NOT NULL UNIQUE,
 SubscriberType VARCHAR(10) NOT NULL CHECK(SubscriberType IN ('Prepaid','Postpaid')),
 Balance DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(Balance>=0),
 PlanID INT NULL REFERENCES dbo.RechargePlans(PlanID),
 ValidityEndDate DATE NULL
);
CREATE TABLE dbo.RechargeHistory(
 RechargeID INT IDENTITY(1,1) PRIMARY KEY,
 SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
 PlanID INT NOT NULL REFERENCES dbo.RechargePlans(PlanID),
 RechargeAmount DECIMAL(10,2) NOT NULL,
 RechargeDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 BalanceAfter DECIMAL(10,2) NOT NULL
);
CREATE TABLE dbo.SubscriberNotifications(
 NotificationID INT IDENTITY(1,1) PRIMARY KEY,
 SubscriberID INT NOT NULL REFERENCES dbo.Subscribers(SubscriberID),
 Message NVARCHAR(200) NOT NULL,
 CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 IsRead BIT NOT NULL DEFAULT 0
);
INSERT dbo.RechargePlans(PlanID,PlanName,RechargeAmount,ValidityDays)
VALUES(1,'Basic 28 Days',199,28),(2,'Data Plus 56 Days',399,56),(3,'Annual',1999,365);
INSERT dbo.Subscribers(SubscriberName,PhoneNumber,SubscriberType,Balance,PlanID,ValidityEndDate)
VALUES('Ravi','9000011111','Prepaid',25,1,DATEADD(DAY,20,CONVERT(date,GETDATE()))),
      ('Divya','9000022222','Prepaid',125,2,DATEADD(DAY,40,CONVERT(date,GETDATE()))),
      ('Manoj','9000033333','Postpaid',10,NULL,NULL),
      ('Priya','9000044444','Prepaid',45,1,DATEADD(DAY,10,CONVERT(date,GETDATE())));
INSERT dbo.RechargeHistory(SubscriberID,PlanID,RechargeAmount,BalanceAfter)
VALUES(3001,1,199,25),(3001,2,399,424),(3002,2,399,125),(3004,1,199,45);
GO
