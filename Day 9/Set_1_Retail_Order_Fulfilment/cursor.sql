/* Cursor implementation */
CREATE OR ALTER PROCEDURE dbo.usp_CreateOrderFollowUps_Cursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @OrderID INT;
    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID FROM dbo.Orders
        WHERE OrderStatus='Pending'
          AND OrderDate < DATEADD(DAY,-3,SYSDATETIME());
    BEGIN TRY
        BEGIN TRANSACTION;
        OPEN order_cursor;
        FETCH NEXT FROM order_cursor INTO @OrderID;
        WHILE @@FETCH_STATUS=0
        BEGIN
            IF NOT EXISTS(SELECT 1 FROM dbo.OrderFollowUps WHERE OrderID=@OrderID)
                INSERT dbo.OrderFollowUps(OrderID,Note)
                VALUES(@OrderID,'Order pending for more than three days. Please contact customer.');
            FETCH NEXT FROM order_cursor INTO @OrderID;
        END;
        CLOSE order_cursor;
        DEALLOCATE order_cursor;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local','order_cursor')>=0 CLOSE order_cursor;
        IF CURSOR_STATUS('local','order_cursor')>-3 DEALLOCATE order_cursor;
        IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
/* Set-based equivalent: processes all qualifying orders in one statement. */
CREATE OR ALTER PROCEDURE dbo.usp_CreateOrderFollowUps_SetBased
AS
BEGIN
    SET NOCOUNT ON;
    INSERT dbo.OrderFollowUps(OrderID,Note)
    SELECT o.OrderID,'Order pending for more than three days. Please contact customer.'
    FROM dbo.Orders o
    WHERE o.OrderStatus='Pending'
      AND o.OrderDate < DATEADD(DAY,-3,SYSDATETIME())
      AND NOT EXISTS(SELECT 1 FROM dbo.OrderFollowUps f WHERE f.OrderID=o.OrderID);
END;
GO
-- EXEC dbo.usp_CreateOrderFollowUps_Cursor;
-- EXEC dbo.usp_CreateOrderFollowUps_SetBased;
SELECT * FROM dbo.OrderFollowUps;
GO
