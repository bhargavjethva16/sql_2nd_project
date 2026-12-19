CREATE DATABASE IF NOT EXISTS data_transformer;

USE data_transformer;

CREATE TABLE IF NOT EXISTS Customers(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(49) NOT NULL,
    LastName VARCHAR(49) NOT NULL,
    Email VARCHAR(99) UNIQUE,
    RegistrationDate date 
);

INSERT INTO Customers (FirstName, LastName, Email, RegistrationDate) VALUES
('Liam', 'OConnor', 'liam.oconnor@example.com', '2025-01-12'),
('Sofia', 'Martinez', 'sofia.martinez@example.com', '2025-01-19'),
('Noah', 'Anderson', 'noah.anderson@example.com', '2025-02-03'),
('Elena', 'Rostova', 'elena.rostova@example.com', '2025-02-14'),
('Lucas', 'Bennett', 'lucas.bennett@example.com', '2025-03-01'),
('Chloe', 'Dubois', 'chloe.dubois@example.com', '2025-03-18'),
('Mateo', 'Silva', 'mateo.silva@example.com', '2025-04-05'),
('Hannah', 'Lindqvist', 'hannah.lindqvist@example.com', '2025-04-22'),
('Kenji', 'Takahashi', 'kenji.takahashi@example.com', '2025-05-09'),
('Amara', 'Okafor', 'amara.okafor@example.com', '2025-05-27'),
('Oliver', 'Whitaker', 'oliver.whitaker@example.com', '2025-06-11'),
('Freja', 'Jensen', 'freja.jensen@example.com', '2025-06-25'),
('Gabriel', 'Mendoza', 'gabriel.mendoza@example.com', '2025-07-08'),
('Nadia', 'Kowalski', 'nadia.kowalski@example.com', '2025-07-30'),
('Ethan', 'Brooks', 'ethan.brooks@example.com', '2025-08-15'),
('Camille', 'Laurent', 'camille.laurent@example.com', '2025-09-02'),
('Soren', 'Lindholm', 'soren.lindholm@example.com', '2025-09-19'),
('Isabella', 'Rossi', 'isabella.rossi@example.com', '2025-10-04'),
('Minjun', 'Park', 'minjun.park@example.com', '2025-10-21'),
('Zara', 'AlMansoor', 'zara.almansoor@example.com', '2025-11-10');


CREATE TABLE IF NOT EXISTS Orders(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-01-15', 149.99),
(2, '2025-01-22', 89.50),
(3, '2025-02-05', 234.00),
(4, '2025-02-18', 45.25),
(5, '2025-03-04', 512.80),
(6, '2025-03-20', 120.00),
(7, '2025-04-08', 67.40),
(8, '2025-04-25', 310.75),
(9, '2025-05-11', 94.60),
(10, '2025-05-29', 188.90),
(11, '2025-06-14', 76.15),
(12, '2025-06-28', 425.00),
(13, '2025-07-10', 58.30),
(14, '2025-08-02', 275.45),
(15, '2025-08-19', 132.10),
(16, '2025-09-05', 640.00),
(17, '2025-09-22', 39.99),
(18, '2025-10-07', 199.50),
(19, '2025-10-24', 154.20),
(20, '2025-11-12', 289.75);

CREATE TABLE IF NOT EXISTS Employees(
    EmployeeId INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(59) NOT NULL,
    LastName VARCHAR(69) NOT NULL,
    Department VARCHAR(39) NOT NULL,
    HireDate date,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees (FirstName, LastName, Department, HireDate, Salary) VALUES
('Liam', 'Miller', 'Engineering', '2022-03-14', 85000.00),
('Olivia', 'Davis', 'Product', '2022-06-01', 78500.00),
('Noah', 'Wilson', 'Engineering', '2023-01-10', 92000.00),
('Emma', 'Moore', 'Marketing', '2023-02-20', 64000.00),
('Jackson', 'Taylor', 'Finance', '2021-11-05', 81000.00),
('Ava', 'Anderson', 'Human Resources', '2024-01-15', 59500.00),
('Lucas', 'Thomas', 'Engineering', '2022-08-22', 96500.00),
('Sophia', 'Jackson', 'Sales', '2023-05-03', 68000.00),
('Aiden', 'White', 'Operations', '2024-03-11', 62500.00),
('Charlotte', 'Harris', 'Product', '2023-09-18', 76000.00),
('Ethan', 'Martin', 'Engineering', '2021-07-19', 102000.00),
('Isabella', 'Thompson', 'Marketing', '2024-06-24', 61000.00),
('Mason', 'Garcia', 'Finance', '2022-10-12', 84000.00),
('Mia', 'Martinez', 'Sales', '2023-11-27', 71500.00),
('Caleb', 'Robinson', 'Operations', '2022-04-04', 69000.00),
('Harper', 'Clark', 'Human Resources', '2023-07-10', 63500.00),
('Logan', 'Rodriguez', 'Engineering', '2024-08-05', 79000.00),
('Evelyn', 'Lewis', 'Product', '2021-09-13', 88500.00),
('Carter', 'Lee', 'Sales', '2024-02-12', 66500.00),
('Abigail', 'Walker', 'Finance', '2023-04-17', 74500.00);

SELECT * FROM Customers INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT * FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT * FROM Customers RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT * FROM Customers LEFT JOIN Orders ON Customers.customerID = Orders.customerID
UNION
SELECT * FROM Customers RIGHT JOIN Orders ON Customers.customerID = Orders.customerID;

SELECT OrderID, customerID, OrderDate, TotalAmount
FROM Orders o1
WHERE TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders o2
    WHERE o1.customerID = o2.customerID
);

SELECT *
FROM Employees AS e1
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees AS e2
    WHERE e1.Department = e2.Department
);

SELECT YEAR(OrderDate) AS All_Years,Month(OrderDate) AS All_Month FROM Orders;

SELECT DATEDIFF('2025-06-28',OrderDate) AS Differnce_In_Days FROM Orders;

SELECT DATE_FORMAT(OrderDate,'%d-%m-%Y') AS Formatted_Date FROM Orders;

SELECT CONCAT(FirstName,' ',LastName) AS Full_Name FROM Customers;

SELECT REPLACE(FirstName,'Lucas','Amara') AS Replace_Method FROM Customers;

SELECT UPPER(FirstName) AS FirstName_Uppercased,LOWER(LastName) AS LastName_Lowercased FROM Customers;


SELECT  TRIM(Email) FROM Customers;

SELECT SUM(TotalAmount) AS Sum_of_TotalAmount FROM Orders;

SELECT *,RANK() OVER (ORDER BY TotalAmount ) AS Ranking_of_TotalAmount FROM Orders; 

SELECT TotalAmount,
CASE
WHEN TotalAmount >= 500 THEN '20% Discount'
WHEN TotalAmount >= 300 THEN '10% Discount'
WHEN TotalAmount >= 100 THEN '5% Discount'
ELSE 'No Discount'
END AS Discounts
FROM Orders;

SELECT Salary,
CASE 
WHEN Salary>=89999 THEN 'High'
WHEN Salary>=49999 THEN 'Medium'
ELSE 'Low'
END AS 'Categorazied_Salary'
FROM Employees;