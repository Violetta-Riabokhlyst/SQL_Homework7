CREATE DATABASE Company;
GO

USE Company;

CREATE TABLE Workers
(
    WorkerID INT PRIMARY KEY IDENTITY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50),
    Salary MONEY,
    DepartmentID INT NOT NULL
);

INSERT INTO Workers VALUES
('Ivan', 'Petrov', 50000, 1),
('Anna', 'Ivanova', 70000, 1),
('Oleg', 'Sidorov', 45000, 2),
('Maria', 'Black', 62000, 2),
('Kate', 'White', NULL, 3);

-- 1
UPDATE Workers
SET Salary = Salary + Salary * 10 / 100
WHERE DepartmentID = 1;

-- 2
DECLARE @Id INT;
SET @Id = 1;

WHILE @Id <= (SELECT MAX(WorkerID) FROM Workers)
BEGIN
    SELECT FirstName
    FROM Workers
    WHERE WorkerID = @Id;

    SET @Id = @Id + 1;
END;

-- 3
SELECT FirstName, Salary,
CASE
    WHEN Salary >= 60000 THEN 'High salary'
    WHEN Salary >= 50000 THEN 'Middle salary'
    ELSE 'Low salary'
END AS Status
FROM Workers;

-- 4
DECLARE @MinMoney MONEY;
SET @MinMoney = 55000;

SELECT *
FROM Workers
WHERE Salary > @MinMoney;

-- 5
UPDATE Workers
SET Salary =
CASE
    WHEN Salary > 60000 THEN Salary + Salary * 5 / 100
    ELSE Salary + Salary * 3 / 100
END;

-- 6
DECLARE @Department INT;
SET @Department = 1;

WHILE @Department <= 3
BEGIN
    SELECT
    @Department AS Department,
    SUM(Salary) AS TotalSalary
    FROM Workers
    WHERE DepartmentID = @Department;

    SET @Department = @Department + 1;
END;

-- 7
SELECT *
FROM Workers
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
)
AND DepartmentID IN
(
    SELECT DepartmentID
    FROM Employees
    GROUP BY DepartmentID
    HAVING AVG(Salary) > 55000
);

-- 8
DECLARE @MinSalary MONEY;
SET @MinSalary = 50000;

DELETE FROM Workers
WHERE DepartmentID = 3
AND Salary < @MinSalary;

-- 9
SELECT DepartmentID,
SUM(Salary) AS TotalSalary
FROM Workers
GROUP BY DepartmentID;

-- 10
UPDATE Workers
SET Salary =
(
    SELECT AVG(Salary)
    FROM Workers
)
WHERE Salary IS NULL;