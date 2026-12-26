/* Stored procedure, scalar function and inline TVF */
CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax(@OrderID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);
    SELECT @Total=COALESCE(SUM(Quantity*UnitPrice),0)*1.18
    FROM dbo.OrderLines WHERE OrderID=@OrderID;
    RETURN @Total;
END;
GO
CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders(@CustomerID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT o.OrderID,o.OrderDate,o.OrderStatus,
           CAST(COALESCE(SUM(ol.Quantity*ol.UnitPrice),0) AS DECIMAL(12,2)) AS Subtotal
    FROM dbo.Orders o
    LEFT JOIN dbo.OrderLines ol ON ol.OrderID=o.OrderID
    WHERE o.CustomerID=@CustomerID
    GROUP BY o.OrderID,o.OrderDate,o.OrderStatus
);
GO
CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @OrderNumber=NULL;
    BEGIN TRY
        IF @Quantity <= 0 THROW 50001,'Quantity must be greater than zero.',1;
        IF NOT EXISTS(SELECT 1 FROM dbo.Customers WHERE CustomerID=@CustomerID)
            THROW 50002,'Customer does not exist.',1;

        BEGIN TRANSACTION;
        DECLARE @Stock INT, @Price DECIMAL(10,2);
        SELECT @Stock=StockQuantity,@Price=SellingPrice
        FROM dbo.Products WITH (UPDLOCK,HOLDLOCK)
        WHERE ProductID=@ProductID;
        IF @Stock IS NULL THROW 50003,'Product does not exist.',1;
        IF @Stock < @Quantity THROW 50004,'Insufficient stock.',1;

        INSERT dbo.Orders(CustomerID,OrderStatus) VALUES(@CustomerID,'Pending');
        SET @OrderNumber=CONVERT(INT,SCOPE_IDENTITY());
        INSERT dbo.OrderLines(OrderID,ProductID,Quantity,UnitPrice)
        VALUES(@OrderNumber,@ProductID,@Quantity,@Price);
        UPDATE dbo.Products SET StockQuantity=StockQuantity-@Quantity
        WHERE ProductID=@ProductID;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        SET @OrderNumber=NULL;
        THROW;
    END CATCH
END;
GO
-- Function and procedure comparison / demonstrations:
-- Function: returns a value usable inside SELECT; it does not place an order.
SELECT OrderID,dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM dbo.Orders;
SELECT * FROM dbo.fn_CustomerOrders(1);
-- Procedure: performs a multi-table transactional operation and returns its identity.
-- DECLARE @NewOrder INT;
-- EXEC dbo.usp_PlaceOrder @CustomerID=1,@ProductID=1,@Quantity=2,@OrderNumber=@NewOrder OUTPUT;
-- SELECT @NewOrder AS CreatedOrderNumber;
GO
