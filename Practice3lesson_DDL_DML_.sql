USE Northwind
GO
SELECT * FROM Products
GO
SELECT ProductName AS [P E T I T O] , UnitsInStock 
FROM Products
GO
SELECT * FROM Employees
GO
SELECT  FirstName , LastName , City FROM Employees
GO
SELECT FirstName + ' ' + LastName AS [FULL NAME] , City AS [SEHER] 
FROM Employees
GO
SELECT FirstName + ' ' + CAST(EmployeeID AS nvarchar(20)) AS[FULL INFO] 
FROM Employees
GO
SELECT CONVERT(nvarchar(20),EmployeeID) + ' ' + FirstName + ' ' + LastName AS[FULL INFO] , City 
FROM Employees
GO
SELECT LTRIM(STR(EmployeeID)) + FirstName +' ' + LastName AS[FULL INFO] 
FROM Employees
GO

-- ORDER BY 

SELECT * FROM Products 
ORDER BY UnitPrice DESC
GO
SELECT * FROM Products 
ORDER BY UnitPrice ASC
GO
SELECT TOP 3 * 
FROM Products 
GO
SELECT TOP 3 ProductName 
FROM Products
GO 
SELECT TOP 3 PERCENT *
FROM Products ORDER BY UnitPrice ASC
GO
SELECT TOP 1 WITH TIES * 
FROM Products ORDER BY CategoryID ASC
GO
SELECT DISTINCT CategoryID
FROM Products ORDER BY CategoryID DESC
GO
SELECT * 
FROM Categories
GO
SELECT * FROM Categories 
WHERE CategoryID > 5
GO