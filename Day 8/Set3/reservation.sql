-- SET 3: RETAIL INVENTORY RESERVATION
IF DB_ID('RetailInventoryDB') IS NULL CREATE DATABASE RetailInventoryDB;
GO
USE RetailInventoryDB;
GO
DROP TABLE IF EXISTS dbo.OrderLines;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
GO

CREATE TABLE dbo.Products
(
    ProductId INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Stock INT NOT NULL CHECK (Stock >= 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0)
);
CREATE TABLE dbo.Orders
(
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    OrderStatus VARCHAR(20) NOT NULL
);
CREATE TABLE dbo.OrderLines
(
    OrderLineId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT NOT NULL FOREIGN KEY REFERENCES dbo.Orders(OrderId),
    ProductId INT NOT NULL FOREIGN KEY REFERENCES dbo.Products(ProductId),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL
);
GO

INSERT INTO dbo.Products VALUES
(1,'Keyboard','Electronics',20,1200),
(2,'Mouse','Electronics',5,500),
(3,'Monitor','Electronics',8,8500),
(4,'Notebook','Stationery',30,80),
(5,'Pen Pack','Stationery',10,150);
GO

-- TASK 1: Reserve stock and insert order + order lines atomically.
DECLARE @CustomerId INT = 9001;
DECLARE @ProductId INT = 2;
DECLARE @Quantity INT = 3;
DECLARE @OrderId INT;
DECLARE @UnitPrice DECIMAL(10,2);

BEGIN TRY
    BEGIN TRAN;

    SELECT @UnitPrice = UnitPrice
    FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
    WHERE ProductId = @ProductId;

    IF @UnitPrice IS NULL
        THROW 53001, 'Product not found.', 1;

    UPDATE dbo.Products
    SET Stock = Stock - @Quantity
    WHERE ProductId = @ProductId
      AND Stock >= @Quantity;

    IF @@ROWCOUNT <> 1
        THROW 53002, 'Insufficient stock.', 1;

    INSERT INTO dbo.Orders (CustomerId, OrderStatus)
    VALUES (@CustomerId, 'PLACED');

    SET @OrderId = SCOPE_IDENTITY();

    INSERT INTO dbo.OrderLines (OrderId, ProductId, Quantity, UnitPrice)
    VALUES (@OrderId, @ProductId, @Quantity, @UnitPrice);

    COMMIT TRAN;
    PRINT CONCAT('Order placed. OrderId = ', @OrderId);
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Order failed: ', ERROR_MESSAGE());
END CATCH;
GO

-- Prove rollback for insufficient stock: request more than available.
DECLARE @BadProductId INT = 2, @BadQuantity INT = 999;
BEGIN TRY
    BEGIN TRAN;

    UPDATE dbo.Products
    SET Stock = Stock - @BadQuantity
    WHERE ProductId = @BadProductId
      AND Stock >= @BadQuantity;

    IF @@ROWCOUNT <> 1
        THROW 53010, 'Insufficient stock - simulated rollback.', 1;

    INSERT INTO dbo.Orders (CustomerId, OrderStatus)
    VALUES (9002, 'PLACED');

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRAN;
    PRINT CONCAT('Expected rollback: ', ERROR_MESSAGE());
END CATCH;
GO

-- TASK 2: Correlated subquery: products below their category average stock.
SELECT P.ProductId, P.ProductName, P.Category, P.Stock
FROM dbo.Products AS P
WHERE P.Stock <
(
    SELECT AVG(CAST(P2.Stock AS DECIMAL(10,2)))
    FROM dbo.Products AS P2
    WHERE P2.Category = P.Category
)
ORDER BY P.Category, P.Stock;
GO

SELECT * FROM dbo.Products ORDER BY ProductId;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.OrderLines;
GO
