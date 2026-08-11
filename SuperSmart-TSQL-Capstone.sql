--ACTIVITY 1
--Creating a Database

CREATE DATABASE SupersMart_DB;
USE SupersMart_DB;

--Creating a Customer Table

CREATE TABLE Customers(
CustomerId INT  NOT NULL PRIMARY KEY,
FirstName VARCHAR(20) NOT NULL,
LastName VARCHAR(20) NOT  NULL,
City VARCHAR(20) NOT NULL,
PHONE INT NULL,
Email VARCHAR(50) NOT NULL
);
DROP TABLE Customers

--Creating an Orders Table

CREATE TABLE Orders(
OrderID INT NOT NULL PRIMARY KEY,
CustomerID INT NOT NULL,
OrderDate DATE NOT NULL,
StatusCode VARCHAR  NOT NULL,
TotalAmount INT NOT NULL
CONSTRAINT FK_Orders_Customers
Foreign KEY(CustomerID)
REFERENCES Customers(CustomerId));

DROP TABLE Orders
--ACTIVITY 2- Populating the Database
--Inserting values into the table with Customer information

INSERT INTO Customers
(CustomerID, FirstName, LastName, City, PHONE, Email)
VALUES
(1, 'John', 'Smith', 'Johannesburg', '0823456789', 'john.smith@email.com'),

(2, 'Jane', 'Williams', 'Gaborone', NULL, 'jane.w@email.com'),

(3, 'Michael', 'Brown', 'Cape Town', '0834567890', 'michael.b@email.com'),

(4, 'Mary', 'Jones', 'Windhoek', '0812233445', 'mary.j@email.com'),

(5, 'Joseph', 'Taylor', 'Johannesburg', NULL, 'joseph.t@email.com'),

(6, 'Jon', 'Anderson', 'Harare', '0771122334', 'jon.a@email.com'),

(7, 'Jan', 'Mokoena', 'Pretoria', '0729988776', 'jan.m@email.com') ;

--Inserting values into the table with order information

INSERT INTO Orders

(OrderID, CustomerID, OrderDate, StatusCode, TotalAmount)

VALUES

(1001, 1, '2026-01-05', 'C', 2500.00),

(1002, 2, '2026-01-10', 'P', 850.00),

(1003, 3, '2026-02-14', 'C', 1200.00),

(1004, 4, '2026-02-20', 'D', 430.00),

(1005, 5, '2026-03-01', 'P', 3200.00),

(1006, 1, '2026-03-15', 'C', 540.00),

(1007, 3,'2026-04-08', 'C', 1750.00),

(1008, 2, '2026-04-20', 'D', 980.00),

(1009, 5, '2026-05-03', 'C', 4500.00),

(1010, 4, '2026-05-17', 'C', 780.00);

SELECT * FROM Customers
SELECT * FROM Orders;

--ACTIVITY 3 - Basic Data Retrieval
-- Displaying certain columns of the Customers table 
-- concatenating First name and Last name into a new column
-- replacing Null values in customers' numbers with a statement
SELECT
	CustomerId AS [Customer ID],
	FirstName + ' ' + LastName AS [Customer Name],
	City,
	COALESCE(CAST(PHONE AS VARCHAR(20)), 'No Phone Number') AS [Phone Number]
FROM Customers

--ACTIVITY 4 - FILTERING DATA
-- A - Filtering Data to show only Customers residing only in Gauteng using the IN operator
-- Selecting certain columns to be displayed
SELECT 
FirstName + ' ' + LastName AS [Customer Name],
Email,
City

FROM Customers
WHERE CITY IN ('Johannesburg', 'Pretoria');

--B 
--Displaying all orders made within the first quarter of the year of 2026
--Filtering the Orders table columns

SELECT
OrderID AS [Order ID],
CustomerID AS [Customer ID],
OrderDate AS [Order Date],
StatusCode AS [Status],
TotalAmount AS [Total Amount]
FROM Orders
WHERE OrderDate BETWEEN '2026-01-01' AND '2026-03-31';

--ACTIVITY 5

--Creating an Inner Join
SELECT
c.FirstName,
o.OrderID,
o.OrderDate,
o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

--Creating a Left Join
SELECT
c.FirstName,
o.OrderID,
o.OrderDate,
o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

--Creating a Right Join
SELECT
c.FirstName,
o.OrderID,
o.OrderDate,
o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o 
ON c.CustomerID = o.CustomerID;


--Creating a Full Outer Join
SELECT
c.FirstName,
o.OrderID,
o.OrderDate,
o.TotalAmount
FROM Customers AS c
FULL OUTER JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

--ACTIVITY 6- Sorting, Aggregation, Date and String Functions
--TASK 1
SELECT
	UPPER(FirstName + ' ' + LastName) AS [Customer Name],
	City AS City,
	LEN(FirstName) AS [length óf First name]
	FROM Customers
	ORDER BY FirstName ASC;

--TASK 2
SELECT
City AS City,
COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY City
ORDER BY TotalCustomers DESC;

--TASK 3
SELECT 
COUNT(*) AS TotalOrders,
AVG(TotalAmount) AS [Average amount],
MAX(TotalAmount) AS[Maximum amount],
MIN(TotalAmount) AS[Minimum amount]
FROM Orders;

--TASK 4
SELECT
	
	OrderID AS [Order ID],
	OrderDate,
	YEAR(OrderDate) as [Order Year],
	MONTH(OrderDate) AS [Order Month],
	DATEDIFF(DAY, OrderDate, GETDATE()) AS DaysSinceOrder
	FROM Orders
	ORDER BY TotalAmount  DESC;

--ACTIVITY 7
--SECTION A
SELECT
    CustomerID,
    FirstName,
    City
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
);

SELECT
    CustomerID,
    FirstName,
    City
FROM Customers C
WHERE EXISTS
(
    SELECT 1
    FROM Orders O
    WHERE O.CustomerID = C.CustomerID
);

--SECTION B
--CREATING a View named CustomerOrders

CREATE VIEW CustomerOrders
AS
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerId = O.CustomerId;

DROP VIEW CustomerOrders;

SELECT * 
FROM CustomerOrders;

   --ACTIVITY 7 - SECTION C
   --STORED PROCEDURE

CREATE PROC GetCustomer
    UPDATE Orders
    SET TotalAmount = TotalAmount + 100
    WHERE OrderId = 1;

    COMMIT TRANSACTION;

    PRINT 'Transaction Successful';
Orders
    @CustomerID INT
AS
BEGIN
    SELECT
        OrderId,
        OrderDate,
        StatusCode,
        TotalAmount
    FROM Orders
    WHERE CustomerId = @CustomerID;
END;
/* EXECUTE STORED PROCEDURE */

EXEC GetCustomerOrders 1;
GO

  -- TRANSACTION
BEGIN TRANSACTION;
BEGIN TRY
    UPDATE Orders
    SET TotalAmount = TotalAmount + 100
    WHERE OrderId = 1;

    COMMIT TRANSACTION;

    PRINT 'Transaction Successful';
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'Transaction Failed';
END CATCH;


  -- IF ELSE

DECLARE @Orders INT;

SELECT @Orders = COUNT(*)
FROM Orders
WHERE CustomerID = 1;

IF @Orders > 0
    PRINT 'Customer has orders';
ELSE
    PRINT 'Customer has no orders';








