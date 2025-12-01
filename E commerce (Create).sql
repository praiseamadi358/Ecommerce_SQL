--CREATE DATABASE EcommerceDB;
USE EcommerceDB
--CREATE TABLE 
Customers (
CustomerID INT IDENTITY(1,1) PRIMARY KEY, 
FullName NVARCHAR(100),
Email NVARCHAR(100),
Phone NVARCHAR(20),
Adress NVARCHAR(255)
);
--CREATE TABLE Products (
ProductID INT IDENTITY(1,1) PRIMARY KEY,
ProductName NVARCHAR(100),
Category NVARCHAR (50), 
Price DECIMAL(10,2),
StockQuantity INT
);

--CREATE TABLE Orders (
order_id INT IDENTITY (1,1)PRIMARY KEY, 
CustomerID INT, 
order_date DATE,
total_amount DECIMAL (10,2),
FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

CREATE TABLE OrderItems(
OrderItemID INT IDENTITY (1,1) PRIMARY KEY, 
order_id INT,
ProductID INT, 
Quantity INT,
ItemPrice Decimal(10,2),
FOREIGN KEY (order_id) REFERENCES Orders (order_id),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Suppliers (
SupplierID INT IDENTITY (1,1) PRIMARY KEY,
SupplierName NVARCHAR (100),
ContactInfo NVARCHAR (255)
);

--INSERT INTO 
Customers (FullName, Email, Phone, Adress)
VALUES
('John Michaels', 'john.michaels@yahoo.com', '08012345678', '12 Willow Street'),
('Sarah Thompson', 'sarah.thompson@gmail.com', '08087654321', '45 Green Lane'),
('David Carter', 'david.carter@gmail.com', '07033445566', '88 Oak Road'),
('Emily Johnson', 'emily.johnson@outlook.com', '08123456789', '27 Hilltop Avenue'),
('Michael Brown', 'michael.brown@yahoo.com', '09011223344', '19 Sunset Boulevard');

INSERT INTO Products 
(ProductName, Category, Price, StockQuantity)
VALUES
('HP Pavilion 15', 'Laptop', 420000, 12),
('Dell Inspiron 14', 'Laptop', 390000, 8),
('iPhone 12', 'Phone', 350000, 5),
('Samsung Galaxy A54', 'Phone', 210000, 15),
('Tecno Spark 10', 'Phone', 95000, 20),
('Logitech M185 Mouse', 'Accessories', 6500, 50),
('Sandisk 64GB Flash Drive', 'Accessories', 4500, 80),
('Lenovo ThinkPad X1', 'Laptop', 780000, 4),
('Sony WH-CH520 Headphones', 'Accessories', 28000, 18),
('Infinix Hot 30', 'Phone', 130000, 10);


INSERT INTO Orders (order_id, CustomerID, order_date, total_amount)
VALUES
(1,1, '2024-10-12', 350000),   -- Customer 1 buys iPhone 12
(23,2, '2024-10-13', 420000),   -- Customer 2 buys HP Laptop
(11,3, '2024-10-15', 13500),   -- Customer 3 buys flash drives
(5,4, '2024-10-16', 210000),   -- Customer 4 buys Samsung A54
(8,5, '2024-10-17', 13000);   -- Customer 5 buys two Logitech mice

SELECT o.order_id, c.FullName AS CustomerName, o.total_amount,o.order_date
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
ORDER BY o.order_date;

SELECT c.FullName AS CustomerName, SUM(o.total_amount) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.FullName
ORDER BY TotalSpent DESC;

SELECT c.FullName
FROM Customers C
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.order_id IS NULL;



