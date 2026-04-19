CREATE TABLE Suppliers (
  SupplierID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactName VARCHAR(255),
  ContactTitle VARCHAR(255),
  Address VARCHAR(255),
  City VARCHAR(255),
  Region VARCHAR(255),
  PostalCode VARCHAR(255),
  Country VARCHAR(255),
  Phone VARCHAR(255),
  Fax VARCHAR(255)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(255),
  SupplierID INT,
  CategoryID INT,
  QuantityPerUnit VARCHAR(255),
  UnitPrice DECIMAL(10, 2),
  UnitsInStock INT,
  UnitsOnOrder INT,
  ReorderLevel INT,
  Discontinued BIT,
  FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  EmployeeID INT,
  OrderDate DATETIME,
  RequiredDate DATETIME,
  ShippedDate DATETIME,
  ShipVia INT,
  Freight DECIMAL(10, 2),
  ShipName VARCHAR(255),
  ShipAddress VARCHAR(255),
  ShipCity VARCHAR(255),
  ShipRegion VARCHAR(255),
  ShipPostalCode VARCHAR(255),
  ShipCountry VARCHAR(255)
);

CREATE TABLE OrderDetails (
  OrderID INT,
  ProductID INT,
  UnitPrice DECIMAL(10, 2),
  Quantity INT,
  Discount DECIMAL(10, 2),
  PRIMARY KEY (OrderID, ProductID),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Stock (
  ProductID INT,
  Quantity INT,
  ReorderLevel INT,
  PRIMARY KEY (ProductID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Suppliers (SupplierID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax)
VALUES
(1, 'Supplier1', 'John Doe', 'CEO', '123 Main St', 'New York', 'NY', '10001', 'USA', '123-456-7890', '123-456-7891'),
(2, 'Supplier2', 'Jane Doe', 'CEO', '456 Elm St', 'Los Angeles', 'CA', '90001', 'USA', '987-654-3210', '987-654-3211');

INSERT INTO Products (ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES
(1, 'Product1', 1, 1, '10', 10.99, 100, 0, 10, 0),
(2, 'Product2', 2, 2, '20', 9.99, 50, 0, 5, 0);

INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, RequiredDate, ShippedDate, ShipVia, Freight, ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry)
VALUES
(1, 1, 1, '2022-01-01', '2022-01-15', '2022-01-10', 1, 10.00, 'John Doe', '123 Main St', 'New York', 'NY', '10001', 'USA'),
(2, 2, 2, '2022-02-01', '2022-02-15', '2022-02-10', 2, 20.00, 'Jane Doe', '456 Elm St', 'Los Angeles', 'CA', '90001', 'USA');

INSERT INTO OrderDetails (OrderID, ProductID, UnitPrice, Quantity, Discount)
VALUES
(1, 1, 10.99, 10, 0.00),
(1, 2, 9.99, 20, 0.00),
(2, 1, 10.99, 15, 0.00),
(2, 2, 9.99, 30, 0.00);

INSERT INTO Stock (ProductID, Quantity, ReorderLevel)
VALUES
(1, 100, 10),
(2, 50, 5);

SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Stock;

SELECT p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantity DESC;

SELECT s.CompanyName, SUM(od.UnitPrice * od.Quantity) AS TotalRevenue
FROM Suppliers s
JOIN Products p ON s.SupplierID = p.SupplierID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY s.CompanyName
ORDER BY TotalRevenue DESC;

SELECT o.OrderID, SUM(od.UnitPrice * od.Quantity) AS TotalCost
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY o.OrderID
ORDER BY TotalCost DESC;

SELECT p.ProductName, SUM(s.Quantity) AS TotalStock
FROM Products p
JOIN Stock s ON p.ProductID = s.ProductID
GROUP BY p.ProductName
ORDER BY TotalStock DESC;