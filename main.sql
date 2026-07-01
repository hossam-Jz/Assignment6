// 1
CREATE TABLE Suppliers(
SupplierId INT PRIMARY KEY AUTO_INCREMENT,
SupplierName TEXT ,
ContactNumber TEXT     
);

CREATE TABLE Products(
ProductID INT  PRIMARY KEY AUTO_INCREMENT,
ProductName TEXT ,
Price decimal,
StockQuantity INT,
SupplierId INT,
FOREIGN KEY(SupplierId) REFERENCES Suppliers (SupplierId)     
);

CREATE TABLE Sales(
SaleID INT PRIMARY KEY AUTO_INCREMENT,
QuantitySold INT,    
SaleDate DATE ,    
ProductId INT ,
FOREIGN KEY(ProductId) REFERENCES Products (ProductID)    
);

// 2 adding categoryn 

ALTER TABLE Products 
ADD Category VARCHAR(255);

// 3 removing Catogory

ALTER TABLE products
DROP Category

// 4 change ContactNumber 

ALTER TABLE suppliers
MODIFY ContactNumber varchar(15);

// 5 ADDING NO NUL

     ALTER TABLE Products
    MODIFY ProductName VARCHAR(255) NOT NULL;
// 6 perform basics

// a 

INSERT INTO suppliers (SupplierName,ContactNumber) VALUES ('FreshFoods','01001234567');

// b

INSERT INTO products (ProductName,Price,StockQuantity,SupplierId) 
VALUES  ('Milk', 15.00, 50, 1),
        ('Bread', 10.00, 30, 1),
        ('Eggs', 20.00, 40, 1);

// c

INSERT INTO Sales (ProductID, QuantitySold, SaleDate)
VALUES (1, 2, '2025-05-20');

// 7 

UPDATE Products
SET Price = 25
WHERE ProductName = 'Bread';

// 8 

DELETE FROM Products
WHERE ProductName = 'Eggs';


// 9
SELECT Products.ProductName,
       SUM(Sales.QuantitySold) AS TotalQuantitySold
FROM Products
JOIN Sales
ON Products.ProductID = Sales.ProductID
GROUP BY Products.ProductName;



 // 10 

SELECT MAX(StockQuantity)AS hightStock FROM products

 // 11

 SELECT *
FROM Suppliers
WHERE SupplierName LIKE 'F%'; 

 // 12

SELECT Products.ProductName
FROM Products
LEFT JOIN Sales
ON Products.ProductID = Sales.ProductID
WHERE Sales.ProductID IS NULL;


 // 13

 SELECT products.ProductName , sales.Salesdate 
FROM products
JOIN sales

on products.ProductId = sales.Productid

// 14 
CREATE USER 'store_manager'@'localhost'
IDENTIFIED BY '123456';
// 15

REVOKE UPDATE
ON *.*
FROM 'store_manager'@'localhost';

// 16 

GRANT DELETE 
ON RetailStore.Sales
TO 'store_manager'@'localhost';