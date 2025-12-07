USE Northwind
GO
SELECT * FROM Products
GO
SELECT * FROM Products
WHERE CategoryID = 1 OR CategoryID = 4 OR CategoryID = 6
GO
SELECT * FROM Products
WHERE CategoryID IN (1,4,6)
GO
SELECT * FROM Employees
WHERE Region IS NOT NULL
GO
SELECT * FROM Products
WHERE UnitPrice BETWEEN 30 AND 50
GO
SELECT * FROM Products
WHERE ProductName LIKE 'c____%'
GO
SELECT * FROM Products
WHERE ProductName LIKE 'c_a%' 
GO
-- INSERT 
INSERT INTO Categories(CategoryName,[Description])
VALUES
('Ufi','Salam'),
('Seid','Aleykum salam')
GO
UPDATE Categories
SET Picture = '01001010010100101010011' 
WHERE CategoryID = 1
GO
SELECT * FROM Categories
GO
UPDATE Categories
SET CategoryName = 'Rolton' , [Description] = 'Rolton'
WHERE CategoryName LIKE 'b%' AND [Description] LIKE 'r%'
GO
SELECT COUNT(*) AS [count of columns] 
FROM Products 
GO
SELECT COUNT(UnitPrice) AS [count of columns] 
FROM Products 
GO
SELECT Region FROM Employees
GO
SELECT  COUNT(Region) AS [Count of Regions (IS NOT NULL)]
FROM Employees
GO
SELECT UnitPrice AS [UNIT-PRICE]
FROM Products
GO
SELECT SUM(UnitPrice) / COUNT(UnitPrice)
FROM Products
GO
SELECT AVG(UnitPrice) AS[AVERAGE OF UNIT-PRICE]
FROM Products
GO
SELECT COUNT(LastName) 
FROM Employees
WHERE LastName LIKE 'd%'
GO
SELECT * FROM Employees
WHERE LastName LIKE 'd%'
GO
SELECT LastName,COUNT(LastName) FROM Employees
GROUP BY  LastName
GO
SELECT UnitPrice,COUNT(UnitPrice) AS[unit price count] 
FROM Products
GROUP BY UnitPrice
HAVING(UnitPrice= 12)



