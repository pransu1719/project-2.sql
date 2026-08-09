create DATABASE DataTransformer;
USE DataTransformer;

1. CUSTOMER TABLE:


CREATE TABLE Customers(
    customerID INT PRIMARY KEY,
    FristName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);


INSERT INTO customers
(customerID, FristName, LastName, Email, RegistrationDate)VALUES
(1,'John', 'Doe','john.doe@gmail.com','2023-06-15'),
(2,'Jane', 'Smith', 'jane.smith@gmail.com', '2023-06-20');



+------------+-----------+----------+----------------------+------------------+
| customerID | FristName | LastName | Email                | RegistrationDate |
+------------+-----------+----------+----------------------+------------------+
|          1 | John      | Doe      | john.doe@gmail.com   | 2023-06-15       |
|          2 | Jane      | Smith    | jane.smith@gmail.com | 2023-06-20       |
+------------+-----------+----------+----------------------+------------------+




2. orders TABLE:

CREATE Table Orders(
    OrderID INT PRIMARY KEY,
    customerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (customerID)
       REFERENCES 
 Customers(CustomerID)
);


INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);


+---------+------------+------------+-------------+
| OrderID | customerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2023-07-01 |      150.50 |
|     102 |          2 | 2023-07-03 |      200.75 |
+---------+------------+------------+-------------+




3 Employees TABLE:



CREATE TABLE Employees(
    EmployeeID INT PRIMARY KEY,
    FristName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);



INSERT INTO Employees
(EmployeeID, FristName, LastName, Department, HireDate, Salary)VALUES
(1, 'Mark', 'Johnson', 'sales', '2022-05-15', 60000),
(2, 'Susan', 'Lee', 'HR', '2022-05-15',  50000);



+------------+-----------+----------+------------+------------+----------+
| EmployeeID | FristName | LastName | Department | HireDate   | Salary   |
+------------+-----------+----------+------------+------------+----------+
|          1 | Mark      | Johnson  | sales      | 2022-05-15 | 60000.00 |
|          2 | Susan     | Lee      | HR         | 2022-05-15 | 50000.00 |
+------------+-----------+----------+------------+------------+----------+



QUERYIES TO PERFORM

1. INNER JOIN:


SELECT
o.OrderID,
o.OrderDate,
o.TotalAmount,
c.CustomerID,
c.FristName,
c.LastName,
c.Email
FROM Orders o
INNER JOIN customers c
ON o.customerID = c.customerID;




+---------+------------+-------------+------------+-----------+----------+----------------------+
| OrderID | OrderDate  | TotalAmount | CustomerID | FristName | LastName | Email                |
+---------+------------+-------------+------------+-----------+----------+----------------------+
|     101 | 2023-07-01 |      150.50 |          1 | John      | Doe      | john.doe@gmail.com   |
|     102 | 2023-07-03 |      200.75 |          2 | Jane      | Smith    | jane.smith@gmail.com |
+---------+------------+-------------+------------+-----------+----------+----------------------+





2. LEFT JOIN:


SELECT
C.CustomerID,
C.FristName,
C.LastName,
O.OrderDate,
O.TotalAmount
FROM Customers c
LEFT JOIN orders o
ON C.CustomerID = O.CustomerID;





+------------+-----------+----------+------------+-------------+
| CustomerID | FristName | LastName | OrderDate  | TotalAmount |
+------------+-----------+----------+------------+-------------+
|          1 | John      | Doe      | 2023-07-01 |      150.50 |
|          2 | Jane      | Smith    | 2023-07-03 |      200.75 |
+------------+-----------+----------+------------+-------------+







3. RIGHT JOIN:



SELECT
O.OrderID,
O.OrderDate,
O.TotalAmount,
C.CustomerID,
C.FristName,
C.LastName
FROM Customers c
RIGHT JOIN orders o
ON C.CustomerID = O.CustomerID;




+---------+------------+-------------+------------+-----------+----------+
| OrderID | OrderDate  | TotalAmount | CustomerID | FristName | LastName |
+---------+------------+-------------+------------+-----------+----------+
|     101 | 2023-07-01 |      150.50 |          1 | John      | Doe      |
|     102 | 2023-07-03 |      200.75 |          2 | Jane      | Smith    |
+---------+------------+-------------+------------+-----------+----------+




4. FULL OUTER JOIN:




SELECT 
    C.CustomerID, 
    C.FristName, 
    C.LastName, 
    O.OrderID, 
    O.OrderDate, 
    O.TotalAmount 
FROM Customers c 
LEFT JOIN orders o ON C.CustomerID = O.CustomerID

UNION

SELECT 
    C.CustomerID, 
    C.FristName, 
    C.LastName, 
    O.OrderID, 
    O.OrderDate, 
    O.TotalAmount 
FROM Customers c 
RIGHT JOIN orders o ON C.CustomerID = O.CustomerID;




+------------+-----------+----------+---------+------------+-------------+
| CustomerID | FristName | LastName | OrderID | OrderDate  | TotalAmount |
+------------+-----------+----------+---------+------------+-------------+
|          1 | John      | Doe      |     101 | 2023-07-01 |      150.50 |
|          2 | Jane      | Smith    |     102 | 2023-07-03 |      200.75 |
+------------+-----------+----------+---------+------------+-------------+




5.subquery orders above AverageAmount


SELECT
c.customerID,
c.FristName,
c.LastName,
o.TotalAmount
FROM Customers C
JOIN orders O
ON c.CustomerID = o.customerID
WHERE o.TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders
);





+------------+-----------+----------+-------------+
| customerID | FristName | LastName | TotalAmount |
+------------+-----------+----------+-------------+
|          2 | Jane      | Smith    |      200.75 |
+------------+-----------+----------+-------------+





6. subquery Salary above average:


SELECT
EmployeeID,
FristName,
LastName,
Department,
Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);



+------------+-----------+----------+------------+----------+
| EmployeeID | FristName | LastName | Department | Salary   |
+------------+-----------+----------+------------+----------+
|          1 | Mark      | Johnson  | sales      | 60000.00 |
+------------+-----------+----------+------------+----------+





7. extract year and month from OrderDate:



SELECT
OrderID,
OrderDate,
YEAR(OrderDate) AS OrderYear,
Month(OrderDate) AS orderMonth
FROM orders;




+---------+------------+-----------+------------+
| OrderID | OrderDate  | OrderYear | orderMonth |
+---------+------------+-----------+------------+
|     101 | 2023-07-01 |      2023 |          7 |
|     102 | 2023-07-03 |      2023 |          7 |
+---------+------------+-----------+------------+





8. difference between order date and current date:



SELECT
OrderID,
OrderDate,
DATEDIFF(CURDATE(), OrderDate)
AS DaysDifference
FROM orders;



+---------+------------+----------------+
| OrderID | OrderDate  | DaysDifference |
+---------+------------+----------------+
|     101 | 2023-07-01 |           1135 |
|     102 | 2023-07-03 |           1133 |
+---------+------------+----------------+



9. format orderdate:


SELECT
OrderID,
OrderDate,
DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM orders;



+---------+------------+---------------+
| OrderID | OrderDate  | FormattedDate |
+---------+------------+---------------+
|     101 | 2023-07-01 | 01-Jul-2023   |
|     102 | 2023-07-03 | 03-Jul-2023   |
+---------+------------+---------------+




10. concatenate FristName + LastName:



SELECT
customerID,
concat(FristName,' ', LastName)AS FullName
FROM customers;



+------------+------------+
| customerID | FullName   |
+------------+------------+
|          1 | John Doe   |
|          2 | Jane Smith |
+------------+------------+





11. Replace string:


SELECT
customerID,
FristName,
Replace(FristName, 'John', 'Jonathan') AS NewName
FROM customers;



+------------+-----------+----------+
| customerID | FristName | NewName  |
+------------+-----------+----------+
|          1 | John      | Jonathan |
|          2 | Jane      | Jane     |
+------------+-----------+----------+



12. uppercase FristName and lowercase LastName:


SELECT
customerID,
   UPPER(FristName) AS 
UpperFirstName,
   LOWER(LastName) AS
 LowerLastName  
   FROM customers;



   +------------+----------------+---------------+
| customerID | UpperFirstName | LowerLastName |
+------------+----------------+---------------+
|          1 | JOHN           | doe           |
|          2 | JANE           | smith         |
+------------+----------------+---------------+



13. TRIM EXTRA SPACES FROMK EMAIL:

SELECT
CustomerID,
Email,
TRIM(Email) AS CleanEmail
FROM customers;


+------------+----------------------+----------------------+
| CustomerID | Email                | CleanEmail           |
+------------+----------------------+----------------------+
|          1 | john.doe@gmail.com   | john.doe@gmail.com   |
|          2 | jane.smith@gmail.com | jane.smith@gmail.com |
+------------+----------------------+----------------------+



14. RUNNING TOTAL OF TOTALAMOUNT:


SELECT
OrderID,
OrderDate,
TotalAmount,
SUM(TotalAmount) OVER (
    ORDER BY OrderDate
) AS RunningTotal
FROM orders;




+---------+------------+-------------+--------------+
| OrderID | OrderDate  | TotalAmount | RunningTotal |
+---------+------------+-------------+--------------+
|     101 | 2023-07-01 |      150.50 |       150.50 |
|     102 | 2023-07-03 |      200.75 |       351.25 |
+---------+------------+-------------+--------------+



15. RANK ORDERS USING RANK():


SELECT
OrderID,
TotalAmount,
RANK() OVER (
    ORDER BY TOTALAMOUNT DESC
) AS OrderRank
FROM orders;



+---------+-------------+-----------+
| OrderID | TotalAmount | OrderRank |
+---------+-------------+-----------+
|     102 |      200.75 |         1 |
|     101 |      150.50 |         2 |
+---------+-------------+-----------+




16. ASSIGN DISCOUNT USING CASE:


SELECT
OrderID,
TotalAmount,
CASE
   WHEN TotalAmount > 1000
THEN '10% Discount'
   WHEN TotalAmount > 500
 THEN '5% Discount'
 End AS Discount
FROM orders;



+---------+-------------+----------+
| OrderID | TotalAmount | Discount |
+---------+-------------+----------+
|     101 |      150.50 | NULL     |
|     102 |      200.75 | NULL     |
+---------+-------------+----------+






17. CATEGORIZE EMPLOYEE SALARY:


SELECT
EmployeeID,
FristName,
LastName,
Salary,
CASE
   WHEN Salary >= 60000 THEN
 'High'  
   WHEN Salary >= 50000 THEN
 'Medium'
 ELSE 'Low'
   END AS SalaryCategory
 FROM Employees;  



 +------------+-----------+----------+----------+----------------+
| EmployeeID | FristName | LastName | Salary   | SalaryCategory |
+------------+-----------+----------+----------+----------------+
|          1 | Mark      | Johnson  | 60000.00 | High           |
|          2 | Susan     | Lee      | 50000.00 | Medium         |
+------------+-----------+----------+----------+----------------+
  






