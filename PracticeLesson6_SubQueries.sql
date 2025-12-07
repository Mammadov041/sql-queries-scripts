
USE Northwind

GO

SELECT * FROM Products
WHERE CategoryID
= (SELECT CategoryID FROM Categories WHERE CategoryName ='Produce')

GO

SELECT * FROM Categories
SELECT * FROM Products
GO

SELECT * ,(
	SELECT CategoryName
	FROM Categories
	WHERE Categories.CategoryID = Products.CategoryID
	)AS [Category Name] 
FROM Products
WHERE CategoryID = (
	SELECT CategoryID 
	FROM Categories 
	WHERE CategoryName = 'Produce'
	)

GO

SELECT * FROM Customers

-- TASK 1 : 
SELECT * FROM Orders
WHERE  CustomerID = (
	SELECT CustomerID
	FROM Customers
	WHERE Orders.CustomerID = Orders.CustomerID
	AND ContactName = 'Aria Cruz'
)


-- TASK 2 : 
SELECT * FROM Orders,[Order Details],Products
WHERE Orders.OrderID = [Order Details].OrderID AND [Order Details].ProductID = Products.ProductID
AND Orders.CustomerID =(
	SELECT CustomerID 
	FROM Customers
	WHERE Customers.ContactName ='Aria Cruz'
)