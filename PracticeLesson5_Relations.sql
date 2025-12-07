USE [master]
GO
-- ------------------------------------------------------------------- ONE TO MANY RELATION 
CREATE DATABASE AcademyDB
GO
USE AcademyDB
GO
CREATE TABLE Groups 
(
	Id bigint PRIMARY KEY IDENTITY(1,1) ,
	[Name] nvarchar(20) NOT NULL UNIQUE ,
	CreationDate datetime2 NOT NULL DEFAULT(GETDATE())
)
GO
CREATE TABLE Students
(
	Id bigint PRIMARY KEY IDENTITY(1,1),
	Firstname nvarchar(20) NOT NULL ,
	Lastname nvarchar(20) NOT NULL ,
	DateOfBirth date NULL,
	Score float NULL ,
	CONSTRAINT CK_Students_Score CHECK(Score BETWEEN 1 AND 12),
	GroupID bigint ,
	CONSTRAINT  FK_Students_GroupID FOREIGN KEY (GroupID) 
	REFERENCES Groups(Id)
)

-- INSERTIONS FOR ONE TO MANY RELATION
USE AcademyDB
GO
insert into Groups ([Name], CreationDate) values ('10_22_1 FBMS', '2/20/2021');
insert into Groups ([Name], CreationDate) values ('10_22_2 FBMS', '9/1/2023');
insert into Groups ([Name], CreationDate) values ('10_22_3 FBMS', '1/24/2022');
insert into Groups ([Name], CreationDate) values ('10_22_4 FBMS', '10/5/2023');
insert into Groups ([Name], CreationDate) values ('10_22_5 FBMS', '8/10/2020');
insert into Groups ([Name], CreationDate) values ('10_22_6 FBMS', '12/28/2021');
insert into Groups ([Name], CreationDate) values ('10_22_7 FBMS', '11/30/2022');
insert into Groups ([Name], CreationDate) values ('10_22_8 FBMS', '6/7/2022');
insert into Groups ([Name], CreationDate) values ('10_22_9 FBMS', '9/30/2023');
insert into Groups ([Name], CreationDate) values ('10_23_1 FBMS', '11/20/2020');
GO
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Penny', 'McLorinan', '9/19/2006', 11.3, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Alvin', 'Drewell', '8/19/1993', 11.4, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Phillip', 'Scanlon', '2/6/2006', 5.6, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bryce', 'Dignall', '12/8/1990', 6.9, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Elinor', 'Bogeys', '4/30/1994', 6.6, 10);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Myron', 'Whatson', '9/23/2006', 3.4, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Rollo', 'Reay', '9/13/2005', 8.6, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Laurice', 'Brimblecombe', '2/21/2005', 3.4, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Irvin', 'Iliffe', '10/5/1991', 7.2, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Faulkner', 'Tarbert', '2/19/2004', 2.3, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Stanfield', 'Pybworth', '1/24/2004', 8.9, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Catherine', 'Gonzalo', '5/9/1993', 4.0, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bonni', 'Gowman', '8/10/2002', 1.7, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Larina', 'Enders', '1/13/2006', 6.5, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Cindy', 'Manueli', '1/22/1995', 11.3, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Morlee', 'Guittet', '1/1/1993', 4.6, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bentlee', 'Harrington', '8/5/1990', 5.2, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Eddy', 'Maliffe', '6/23/2004', 8.9, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Jozef', 'Udall', '1/3/1987', 10.6, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Ingamar', 'Gosart', '7/6/1994', 2.1, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Xaviera', 'Stickney', '8/2/2005', 9.7, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Berti', 'Philbin', '5/23/1995', 10.8, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Meredeth', 'Ottiwill', '7/15/1985', 4.3, 10);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Charmion', 'Leary', '9/11/1992', 3.6, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Rowena', 'Jillings', '5/14/2003', 11.8, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Zebulon', 'Roggieri', '1/17/2000', 7.0, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Arly', 'Justun', '12/23/2005', 10.7, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Nealson', 'Roby', '7/7/2004', 8.8, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Randy', 'Brouwer', '3/29/2005', 1.9, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Ernst', 'Spowage', '9/27/2004', 2.4, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Spense', 'Mowles', '8/5/1986', 9.0, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Jacquelyn', 'Linskill', '6/18/2006', 8.7, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Kimberly', 'McTerrelly', '7/21/2004', 11.4, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Erna', 'Liversedge', '3/25/2000', 11.9, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Yevette', 'Henric', '2/20/1985', 5.2, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Crysta', 'Schiersch', '3/18/1985', 2.3, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Stanislaw', 'Ohm', '4/18/1985', 9.7, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Kally', 'Chasmoor', '7/26/1990', 4.2, 10);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Andrei', 'Tabart', '11/3/1992', 6.7, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Lion', 'McEneny', '2/16/1988', 1.3, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bond', 'Leavesley', '1/13/2006', 9.2, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Shae', 'Gristhwaite', '4/12/2006', 7.2, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Kala', 'Rothschild', '5/22/1999', 1.8, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Diana', 'Dauber', '6/30/1995', 4.8, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Burton', 'Rude', '12/26/1988', 2.1, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Glen', 'Shevlin', '6/23/1995', 5.2, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Hetti', 'Letten', '5/30/1986', 6.3, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Dicky', 'Cuerda', '8/31/1992', 3.3, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Nero', 'Henrot', '4/22/1993', 9.6, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Joyan', 'Reburn', '5/30/2006', 9.9, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Halsey', 'Dorney', '12/8/1989', 3.4, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Ettie', 'Chatfield', '5/22/1987', 1.2, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Kimberli', 'Jenney', '2/22/1987', 3.8, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Duncan', 'De Hoogh', '6/16/1995', 8.1, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Danica', 'Deport', '6/28/2003', 7.0, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Allister', 'Radcliffe', '7/23/2001', 8.0, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Wenonah', 'Bownd', '1/16/1996', 10.9, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Gleda', 'Sadlier', '2/11/1999', 3.3, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Benton', 'Cowitz', '8/5/1994', 7.6, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Zacharias', 'Scanlan', '12/18/2000', 7.4, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Hardy', 'Turnbull', '1/17/2005', 2.8, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Wadsworth', 'Henriquet', '7/6/1991', 2.0, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Lindsy', 'Boyett', '7/13/1990', 7.2, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Dimitri', 'Pratty', '9/22/2001', 8.3, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Lula', 'Gallgher', '2/25/2001', 7.1, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Dacy', 'Flux', '11/8/2000', 3.4, 10);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Cordy', 'McCraw', '9/2/2002', 9.2, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Trudey', 'Bleacher', '10/27/2000', 1.2, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Ardra', 'Ashall', '10/1/1985', 2.8, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Maximilien', 'Hammand', '6/27/1998', 1.1, 10);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Hermione', 'Outhwaite', '10/28/2005', 8.0, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Jase', 'Beer', '4/14/1989', 11.8, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Jodi', 'O''Corren', '4/1/1993', 10.7, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Gillian', 'Kimbley', '10/1/1985', 2.1, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Elane', 'Scad', '8/4/1994', 4.7, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Clarette', 'Aspden', '9/15/2006', 3.1, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Berkeley', 'Eagle', '7/31/2003', 8.4, 7);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Morganne', 'Jerzykiewicz', '9/30/1995', 5.3, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Dorotea', 'Slane', '10/8/1998', 10.2, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Baldwin', 'Yalden', '2/20/1986', 2.4, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Sergeant', 'Seeviour', '3/18/1998', 9.0, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Avril', 'Prestige', '4/21/1994', 6.1, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Griz', 'Arrighini', '2/28/1986', 11.4, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Toby', 'Sorro', '2/19/1992', 8.9, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Cairistiona', 'Stamper', '12/24/1994', 3.5, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Udell', 'Manns', '7/4/1998', 5.2, 8);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Mandel', 'Greig', '10/14/2006', 7.9, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Maure', 'Stallen', '4/7/2000', 8.9, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bethanne', 'Cantu', '1/5/1989', 7.6, 3);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Gerek', 'Bascomb', '8/3/1986', 6.6, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Neda', 'Darrel', '8/30/1998', 11.8, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Ardene', 'Burley', '4/18/1986', 11.9, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Marianna', 'Paulmann', '7/9/1996', 9.7, 6);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Marje', 'Josling', '4/17/1987', 11.8, 1);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Bruis', 'Philot', '2/18/2003', 9.4, 4);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Annecorinne', 'Duckels', '12/30/1996', 7.1, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Elli', 'Brimmicombe', '11/10/1990', 5.4, 9);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Tymon', 'Bremmell', '11/3/2000', 6.6, 2);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Rabbi', 'Warnock', '12/4/1998', 9.0, 5);
insert into Students (Firstname, Lastname, DateOfBirth, Score, GroupID) values ('Derron', 'Ilyukhov', '11/29/1991', 1.4, 5);
insert into Students (Firstname,Lastname,DateOfBirth,Score,GroupID) values ('Saed','Mamedov','07/16/2005',12,1)
GO 
SELECT * FROM Groups
GO
SELECT * FROM Students
GO
SELECT * FROM Students AS s,Groups AS g
WHERE s.GroupID = g.Id
GO
-- ------------------------------------------------------------ONE TO ONE RELATION 
CREATE TABLE Countries
(
	Id bigint PRIMARY KEY IDENTITY(1,1) ,
	[Name] nvarchar (30) NOT NULL 
)
GO
CREATE TABLE Capitals
(
	Id bigint PRIMARY KEY IDENTITY(1,1),
	[Name]nvarchar(30) NOT NULL,
	CountryID bigint ,
	CONSTRAINT UK_Capitals_CountryID UNIQUE (CountryID),
	CONSTRAINT FK_Capitals_CountryID FOREIGN KEY (CountryID) 
	REFERENCES Countries(Id)
	on update cascade
)
GO
INSERT INTO Countries
VALUES('Azerbaijan'),('Russia'),('Georgia'),('Kurdistan'),('Turkey')
GO
SELECT* FROM Countries
GO
DELETE Capitals
WHERE [Name] = 'Baku'
GO
SELECT * FROM Capitals
GO
INSERT INTO Capitals
VALUES
('Baku',1),
('Moscow',2),
('Tbilisi',3),
('Arbil',4),
('Turkey',5)
GO
SELECT * FROM Capitals
GO
SELECT * FROM Countries ,Capitals
WHERE Countries.Id = Capitals.CountryID
GO
-- -----------------------------------------------------------------------------"MANY TO MANY" RELATION 


-- TASK 1 :
-- BU IKI SEHERDEN OLAN CUSTOMERLERIN VERDIYI SIFERISHLERDEN 
-- QIYMETI 8 ILE 50 ARASINDA OLANLARIN CompanyName , ContactName , Addressini 
-- VE Order in ShipAddressini , ShipCity - ni CIXARIN 
USE Northwind
GO
SELECT * FROM Customers
GO
SELECT * FROM Orders
GO
SELECT * FROM Products
GO
SELECT * FROM [Order Details]
GO
SELECT CompanyName,ContactName,[Address],ShipAddress,ShipCity 
FROM Customers AS C , Orders AS O 
WHERE (C.CustomerID = O.CustomerID) AND (O.ShipCity IN ('London','Madrid')) AND (O.Freight BETWEEN 8 AND 50)
GO
-- TASK 2 : 
-- CUSTOMERLERDEN LONDONDA YASAYAN CUSTOMERLERIN SIFARISLERINDEKI 
-- MEHSULLARDAN QIYMETI 5 DEN BAHA 15 DEN UCUZ PRODUCTLARI EKARANA CIXARIN 
-- Productun adi , musterinin adi , productun qiymeti
SELECT ProductName,ContactName,P.UnitPrice
FROM Customers AS C , Products AS P ,Orders AS O , [Order Details] AS OD
WHERE (C.CustomerID = O.CustomerID AND O.OrderID = OD.OrderID AND OD.ProductID = P.ProductID) 
AND C.City = 'London' 
AND (P.UnitPrice BETWEEN 5 AND  15)
GO
SELECT *
FROM Customers AS C ,Orders AS O,  [Order Details] AS OD,Products AS P  
WHERE (C.CustomerID = O.CustomerID AND O.OrderID = OD.OrderID AND OD.ProductID = P.ProductID) 
AND C.City = 'London' 
AND (P.UnitPrice BETWEEN 5 AND  15)
GO