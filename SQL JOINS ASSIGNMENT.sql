
create database join1;
use JOIN1;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount INT
);
DROP TABLE ORDERS;

INSERT INTO Orders VALUES
(101, 1, '2024-10-01', 250),
(102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);

SELECT*FROM ORDERS;

CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Payments VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 1, '2024-10-15', 200);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Employees VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);
-- Quetion1  Retrieve all customers who have placed at least one order.
-- Ans--> we have 3 method to do this 
-- 1st
SELECT DISTINCT c.CustomerID, c.CustomerName, c.City
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;
-- 2nd
SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
);
-- 3rd
SELECT *
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.CustomerID = c.CustomerID
);
-- Note order table me customer id 6 ka koi relation customer table se nahi hai to wo result me nahi aaya hai

-- Question2  . Retrieve all customers and their orders, including customers who have not placed any orders.

-- Ans--> 
SELECT 
    c.CustomerID,
    c.CustomerName,
    c.City,
    o.OrderID,
    o.OrderDate,
    o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;
-- Note--> yaha bhi order table me customerid 6 ka koi relation customer table se nahi hai to wo result me nahi aaya hai 
-- Note--> customerid 6 ko koi record customer table nahi hai

-- Question 3   Retrieve all orders and their corresponding customers, including orders placed by unknown customers
-- Ans-->
SELECT
    o.OrderID,
    o.OrderDate,
    o.Amount,
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;
-- order id 105 ka customer id NULL hai kyu ki wo customer table me hai hi nahi

-- Quetion 4   Display all customers and orders, whether matched or not
-- Ans--> 
SELECT
    c.CustomerID,
    c.CustomerName,
    c.City,
    o.OrderID,
    o.OrderDate,
    o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City,
    o.OrderID,
    o.OrderDate,
    o.Amount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- Question 5  . Find customers who have not placed any orders.
-- Ans--> 
SELECT 
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


-- Question 6   Retrieve customers who made payments but did not place any orders
-- ANs-->
SELECT DISTINCT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- here you will find zero customer who have made payment but did not place any order.alter


-- Question 7  Generate a list of all possible combinations between Customers and Orders

-- Ans-->
SELECT
    c.CustomerID,
    c.CustomerName,
    o.OrderID,
    o.OrderDate,
    o.Amount
FROM Customers c
CROSS JOIN Orders o;


-- Question 8  Show all customers along with order and payment amounts in one table.

-- Ans--> 
SELECT
    c.CustomerID,
    c.CustomerName,
    COALESCE(o.TotalOrderAmount, 0)   AS TotalOrderAmount,
    COALESCE(p.TotalPaymentAmount, 0) AS TotalPaymentAmount

FROM Customers c

LEFT JOIN (
    SELECT CustomerID, SUM(Amount) AS TotalOrderAmount
    FROM Orders
    GROUP BY CustomerID
) o
ON c.CustomerID = o.CustomerID

LEFT JOIN (
    SELECT CustomerID, SUM(Amount) AS TotalPaymentAmount
    FROM Payments
    GROUP BY CustomerID
) p
ON c.CustomerID = p.CustomerID;


-- Question 9   Retrieve all customers who have both placed orders and made payments
-- Ans-->
SELECT DISTINCT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID;


