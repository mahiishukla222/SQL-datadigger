CREATE DATABASE datadigger ;



CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);


INSERT INTO Customers
VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Bob', 'bob@gmail.com', 'Surat'),
(3, 'Charlie', 'charlie@gmail.com', 'Rajkot'),
(4, 'David', 'david@gmail.com', 'Vadodara'),
(5, 'Emma', 'emma@gmail.com', 'Mumbai');


SELECT * FROM Customers;


UPDATE Customers
SET Address = 'Gandhinagar'
WHERE CustomerID = 1;

DELETE FROM Customers
WHERE CustomerID = 5;


SELECT * FROM Customers
WHERE Name = 'Alice';




CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, 7-11-2026, 56600),
(102, 2, 15-11-2026, 1500),
(103, 1, 26-11-2026, 2000),
(104, 3, 5-12-2026, 4500),
(105, 4, 12-12-2026, 2400);




SELECT * FROM Orders;


SELECT * FROM Orders
WHERE CustomerID = 1;


UPDATE Orders
SET TotalAmount = 60000
WHERE OrderID = 101;


DELETE FROM Orders
WHERE OrderID = 105;



SELECT MAX(TotalAmount) AS Highest_Order
FROM Orders;

	

SELECT AVG(TotalAmount) AS Average_Order
FROM Orders;



CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);


INSERT INTO Products VALUES
(1, 'Laptop', 55000, 10),
(2, 'Mouse', 800, 50),
(3, 'Keyboard', 1500, 30),
(4, 'Headphones', 2000, 20),
(5, 'Old Cable', 300, 0);



SELECT * FROM Products;

SELECT * FROM Products
ORDER BY Price DESC;


UPDATE Products
SET Price = 60000
WHERE ProductID = 1;


DELETE FROM Products
WHERE Stock = 0;


SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;


SELECT MAX(Price) AS Highest_Price
FROM Products;


SELECT MIN(Price) AS Lowest_Price
FROM Products;


INSERT INTO OrderDetails VALUES
(1, 101, 1, 1, 55000),
(2, 101, 2, 2, 1600),
(3, 102, 3, 1, 1500),
(4, 103, 4, 2, 4000),
(5, 104, 2, 3, 2400);


SELECT * FROM OrderDetails;


SELECT * FROM OrderDetails
WHERE OrderID = 101;


SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS Total_Quantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;


SELECT COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 2;




