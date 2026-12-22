USE RetailDB;
GO
INSERT INTO Category VALUES (1,'Grocery'),(2,'Dairy'),(3,'Beverages'),(4,'Snacks'),(5,'Stationery'),(6,'Electronics'),(7,'Toys'),(8,'Kitchen'),(9,'Personal Care'),(10,'Cleaning');
INSERT INTO Supplier VALUES (1,'Anand Traders','9000000001'),(2,'Bharat Dairy','9000000002'),(3,'CoolSip','9000000003'),(4,'Crunchy Foods','9000000004'),(5,'PaperHouse','9000000005'),(6,'VoltMart','9000000006'),(7,'PlayJoy','9000000007'),(8,'HomeChef','9000000008'),(9,'CarePlus','9000000009'),(10,'SparkleCo','9000000010');
INSERT INTO Warehouse VALUES (1,'Chennai'),(2,'Coimbatore'),(3,'Bengaluru'),(4,'Hyderabad'),(5,'Kochi'),(6,'Madurai'),(7,'Salem'),(8,'Mysuru'),(9,'Trichy'),(10,'Erode');
INSERT INTO Product (SKU,ProductName,CategoryID,SupplierID,ReorderLevel,Discontinued) VALUES
('SKU01','Rice 5kg',1,1,20,0),('SKU02','Milk 1L',2,2,50,0),('SKU03','Cola 500ml',3,3,40,0),('SKU04','Chips',4,4,30,0),('SKU05','Notebook',5,5,25,0),
('SKU06','USB Cable',6,6,15,0),('SKU07','Puzzle',7,7,10,1),('SKU08','Pan',8,8,10,0),('SKU09','Shampoo',9,9,20,0),('SKU10','Detergent',10,10,20,1);
INSERT INTO Stock VALUES ('SKU01',1,100),('SKU02',2,80),('SKU03',3,60),('SKU04',4,45),('SKU05',5,200),('SKU06',6,35),('SKU07',7,5),('SKU08',8,18),('SKU09',9,50),('SKU10',10,0);
GO
-- Four inserts that MUST FAIL (separate batches, so each one runs)
INSERT INTO Category VALUES (1,'Duplicate');            -- duplicate key
GO
INSERT INTO Stock VALUES ('SKU99',1,5);                 -- missing parent
GO
INSERT INTO Stock VALUES ('SKU01',2,-5);                -- negative quantity
GO
INSERT INTO Product (SKU,ProductName,CategoryID,SupplierID) VALUES ('SKU11',NULL,1,1); -- NULL in mandatory column
GO
-- Correct a supplier phone
SELECT * FROM Supplier WHERE SupplierID = 2;
UPDATE Supplier SET Phone = '9888800002' WHERE SupplierID = 2;
SELECT * FROM Supplier WHERE SupplierID = 2;
-- Remove discontinued SKUs (their Stock rows cascade)
SELECT p.SKU,p.ProductName,s.Quantity FROM Product p LEFT JOIN Stock s ON s.SKU=p.SKU WHERE p.Discontinued = 1;
DELETE FROM Product WHERE Discontinued = 1;
SELECT p.SKU,p.ProductName,s.Quantity FROM Product p LEFT JOIN Stock s ON s.SKU=p.SKU WHERE p.Discontinued = 1;
GO
