/* Set 1 - Retail Order Fulfilment
   SQL Server 2025 | Run this file first in a test database.
*/
IF OBJECT_ID('dbo.OrderFollowUps','U') IS NOT NULL DROP TABLE dbo.OrderFollowUps;
IF OBJECT_ID('dbo.OrderLines','U') IS NOT NULL DROP TABLE dbo.OrderLines;
IF OBJECT_ID('dbo.Orders','U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products','U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Suppliers','U') IS NOT NULL DROP TABLE dbo.Suppliers;
IF OBJECT_ID('dbo.Customers','U') IS NOT NULL DROP TABLE dbo.Customers;
GO
CREATE TABLE dbo.Customers(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE dbo.Suppliers(
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Products(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL CHECK(SellingPrice >= 0),
    CostPrice DECIMAL(10,2) NOT NULL CHECK(CostPrice >= 0),
    SupplierID INT NOT NULL REFERENCES dbo.Suppliers(SupplierID),
    StockQuantity INT NOT NULL CHECK(StockQuantity >= 0),
    ReorderLevel INT NOT NULL DEFAULT 10 CHECK(ReorderLevel >= 0)
);
CREATE TABLE dbo.Orders(
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT NOT NULL REFERENCES dbo.Customers(CustomerID),
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    OrderStatus VARCHAR(20) NOT NULL DEFAULT 'Pending'
      CHECK(OrderStatus IN ('Pending','Processing','Shipped','Delivered','Cancelled'))
);
CREATE TABLE dbo.OrderLines(
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID INT NOT NULL REFERENCES dbo.Products(ProductID),
    Quantity INT NOT NULL CHECK(Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK(UnitPrice >= 0)
);
CREATE TABLE dbo.OrderFollowUps(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    FollowUpDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Note NVARCHAR(250) NOT NULL
);
INSERT dbo.Customers(CustomerName,Email) VALUES
('Arun Kumar','arun@example.com'),('Meena S','meena@example.com');
INSERT dbo.Suppliers(SupplierName) VALUES ('ABC Distributors'),('Global Supplies');
INSERT dbo.Products(ProductName,SellingPrice,CostPrice,SupplierID,StockQuantity,ReorderLevel)
VALUES ('Keyboard',799,500,1,25,10),('Mouse',399,220,2,8,10),('Monitor',8999,7000,1,12,5);
INSERT dbo.Orders(CustomerID,OrderDate,OrderStatus)
VALUES (1,DATEADD(DAY,-5,SYSDATETIME()),'Pending'),
       (2,DATEADD(DAY,-1,SYSDATETIME()),'Pending');
INSERT dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
VALUES (1001,1,2,799),(1002,2,1,399);
GO
