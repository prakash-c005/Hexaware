/* Run after schema.sql */
CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT o.OrderID,o.OrderDate,o.OrderStatus,c.CustomerID,c.CustomerName,
       SUM(ol.Quantity) AS TotalItems,
       SUM(ol.Quantity * ol.UnitPrice) AS OrderAmount
FROM dbo.Orders AS o
JOIN dbo.Customers AS c ON c.CustomerID=o.CustomerID
JOIN dbo.OrderLines AS ol ON ol.OrderID=o.OrderID
GROUP BY o.OrderID,o.OrderDate,o.OrderStatus,c.CustomerID,c.CustomerName;
GO
CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT ProductID,ProductName,SellingPrice,StockQuantity,ReorderLevel
FROM dbo.Products
WHERE StockQuantity <= ReorderLevel;
GO
/* Updatable view: only rows with StockQuantity <= ReorderLevel can be changed
   through this view; CHECK OPTION rejects updates that move a row outside it. */
CREATE OR ALTER VIEW dbo.vw_reorder_products
AS
SELECT ProductID,ProductName,StockQuantity,ReorderLevel
FROM dbo.Products
WHERE StockQuantity <= ReorderLevel
WITH CHECK OPTION;
GO
-- Demonstration (uncomment to test): succeeds only if resulting row remains low-stock.
-- UPDATE dbo.vw_reorder_products SET StockQuantity = ReorderLevel WHERE ProductID = 2;
-- This is rejected because it moves the row outside the view:
-- UPDATE dbo.vw_reorder_products SET StockQuantity = ReorderLevel + 5 WHERE ProductID = 2;
SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
GO
