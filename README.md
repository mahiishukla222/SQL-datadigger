# SQL-datadigger

# watch video----
https://drive.google.com/file/d/1QrNIk04kpDFhLk_tRIarLM6IDWs9ZilH/view?usp=drive_link

DataDigger -- Customer & Order Management Database
A beginner-friendly SQL project that demonstrates database creation,
table design, inserting records, retrieving data, updating and deleting
records, filtering, sorting, and aggregate functions.
Project Overview
Database name: datadigger

The project manages: - Customer information - Customer orders - Product
information - Order line items and sales quantities
Database Structure
  Table                               Purpose
  Customers                         Stores customer names, email
addresses, and locations

  Orders                            Stores order dates and total
amounts for customers

  Products                          Stores product names, prices, and
available stock
OrderDetails                      Stores the products and quantities
included in each order
Relationships
- Customers.CustomerID is the primary key in Customers.
- Orders.CustomerID is a foreign key referencing
  Customers.CustomerID.
- OrderDetails.OrderID should reference Orders.OrderID.
- OrderDetails.ProductID should reference Products.ProductID.
SQL Concepts Demonstrated
- CREATE DATABASE and CREATE TABLE
- Primary keys and foreign keys
- INSERT INTO to add records
- SELECT to retrieve records
- WHERE to filter records
- UPDATE to modify records
- DELETE to remove records
- ORDER BY to sort records
- BETWEEN to filter a range of values
- Aggregate functions: MAX(), MIN(), AVG(), SUM(), and
  COUNT()
- GROUP BY to summarize data by product
- LIMIT to display a limited number of results
How to Run
1. Open MySQL Workbench or another MySQL client.
2. Run the database creation statement:
   CREATE DATABASE datadigger;
3. Select the database:
   USE datadigger;
4. Create the tables before inserting their records.
5. Run the INSERT, SELECT, UPDATE, and DELETE statements.
Important Fixes Before Running
The supplied SQL needs these adjustments to run correctly:
1. Use the database
Add this immediately after creating the database:
USE datadigger;
2. Write dates as strings
MySQL date values should be written in YYYY-MM-DD format and enclosed
in quotes. For example:
INSERT INTO Orders VALUES
(101, 1, '2026-11-07', 56600),
(102, 2, '2026-11-15', 1500),
(103, 1, '2026-11-26', 2000),
(104, 3, '2026-12-05', 4500),
(105, 4, '2026-12-12', 2400);
3. Create OrderDetails before inserting records
The supplied SQL inserts into OrderDetails, but does not create that
table. Create it first:
CREATE TABLE OrderDetails (
    DetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
Then run the INSERT INTO OrderDetails statement.
Example Queries
Find the highest order amount:
SELECT MAX(TotalAmount) AS Highest_Order
FROM Orders;
Calculate average order amount:
SELECT AVG(TotalAmount) AS Average_Order
FROM Orders;
Calculate total revenue from order details:
SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;
Find the top 3 products by quantity sold:
SELECT ProductID, SUM(Quantity) AS Total_Quantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Quantity DESC
LIMIT 3;
Notes
- Run the CREATE TABLE statements before inserting data into those
  tables.
- Insert parent records before child records when using foreign keys.
  For example, create customers before orders, and orders/products
  before order details.
- Run update and delete statements carefully, because they permanently
  change data unless a transaction or backup is used.
- The examples use MySQL syntax, including LIMIT.
Author
Created as a SQL database practice project.
