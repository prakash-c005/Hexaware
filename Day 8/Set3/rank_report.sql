-- SET 3 TASKS 3-4: Top three products by category and month-on-month sales.
USE RetailInventoryDB;
GO

-- Add illustrative sales history. This is a report/demo table.
DROP TABLE IF EXISTS dbo.ProductSales;
CREATE TABLE dbo.ProductSales
(
    SaleId INT IDENTITY(1,1) PRIMARY KEY,
    ProductId INT NOT NULL REFERENCES dbo.Products(ProductId),
    SaleMonth DATE NOT NULL,
    QuantitySold INT NOT NULL CHECK (QuantitySold >= 0),
    UNIQUE (ProductId, SaleMonth)
);

INSERT INTO dbo.ProductSales (ProductId, SaleMonth, QuantitySold) VALUES
(1,'2026-09-01',12),(1,'2026-10-01',15),(1,'2026-11-01',18),
(2,'2026-09-01',20),(2,'2026-10-01',17),(2,'2026-11-01',22),
(3,'2026-09-01',5),(3,'2026-10-01',8),(3,'2026-11-01',7),
(4,'2026-09-01',30),(4,'2026-10-01',28),(4,'2026-11-01',35),
(5,'2026-09-01',25),(5,'2026-10-01',27),(5,'2026-11-01',26);
GO

-- TASK 3: Rank products by total sales within each category and return top 3.
;WITH ProductTotals AS
(
    SELECT P.ProductId, P.ProductName, P.Category,
           SUM(S.QuantitySold) AS TotalUnitsSold
    FROM dbo.Products AS P
    JOIN dbo.ProductSales AS S ON S.ProductId = P.ProductId
    GROUP BY P.ProductId, P.ProductName, P.Category
),
RankedProducts AS
(
    SELECT *,
           ROW_NUMBER() OVER
             (PARTITION BY Category ORDER BY TotalUnitsSold DESC, ProductId) AS CategoryRow
    FROM ProductTotals
)
SELECT ProductId, ProductName, Category, TotalUnitsSold, CategoryRow
FROM RankedProducts
WHERE CategoryRow <= 3
ORDER BY Category, CategoryRow;
GO

-- TASK 4: LAG and LEAD month-on-month change for each product.
;WITH MonthlySales AS
(
    SELECT P.ProductId, P.ProductName, P.Category,
           S.SaleMonth, S.QuantitySold,
           LAG(S.QuantitySold) OVER
             (PARTITION BY P.ProductId ORDER BY S.SaleMonth) AS PreviousMonthSales,
           LEAD(S.QuantitySold) OVER
             (PARTITION BY P.ProductId ORDER BY S.SaleMonth) AS NextMonthSales
    FROM dbo.Products AS P
    JOIN dbo.ProductSales AS S ON S.ProductId = P.ProductId
)
SELECT ProductId, ProductName, Category, SaleMonth, QuantitySold,
       PreviousMonthSales,
       QuantitySold - PreviousMonthSales AS ChangeFromPreviousMonth,
       NextMonthSales
FROM MonthlySales
ORDER BY ProductId, SaleMonth;
GO
