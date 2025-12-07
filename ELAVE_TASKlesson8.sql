--1. Create a database "Teachers" and add two tables to it.
USE master
GO
CREATE DATABASE Teachers
GO
USE Teachers
GO
CREATE TABLE Posts
(
	Id INT 
	CONSTRAINT PK_Posts_Id PRIMARY KEY (Id),
	[Name] NVARCHAR(20)
)
GO
CREATE TABLE Teachers
(
	Id INT ,
	CONSTRAINT PK_Teachers_Id 
	PRIMARY KEY (Id),
	[Name] NVARCHAR(15),
	Code CHAR(10),
	IdPost INT ,
	CONSTRAINT FK_Teachers_IdPost 
	FOREIGN KEY (IdPost)
	REFERENCES Posts(Id),
	Tel CHAR(7),
	Salary INT ,
	Rise NUMERIC(6,2),
	HireDate DATETIME
)
GO
--2. Delete the "POSTS" table.
DROP TABLE Posts
GO
--3. In the "TEACHERS" table, delete the "IdPost" column.
ALTER TABLE Teachers
DROP CONSTRAINT FK_Teachers_IdPost -- after this u can delete 'IdPost' colun with foreign key constraint
ALTER TABLE Teachers
DROP COLUMN IdPost
GO
--4. For the "HireDate" column, create a limit: the date of hiring must be at least 01/01/1990.
ALTER TABLE Teachers
ADD CONSTRAINT CK_Teachers_HireDate CHECK (CAST(HireDate AS DATE) >= '01/01/1990') 
GO
--5. Create a unique constraint for the "Code" column.
ALTER TABLE Teachers
ADD CONSTRAINT UK_Teachers_Code UNIQUE (Code)
GO
--6. Change the data type In the Salary field from INTEGER to NUMERIC (6,2).
ALTER TABLE Teachers
ALTER COLUMN Salary NUMERIC(6,2)
GO
--7. Add to the table "TEACHERS" the following restriction: the salary should not be less than
--1000, but also should not Exceed 5000.
ALTER TABLE Teachers
ADD CONSTRAINT CK_Teachers_Salary 
CHECK (Salary BETWEEN 1000 AND 5000)
GO
--8. Rename Tel column to Phone.
EXEC sp_rename 'Teachers.Tel', 'Phone', 'COLUMN'
GO
--9. Change the data type in the Phone field from CHAR (7) to CHAR (11).
ALTER TABLE Teachers
ALTER COLUMN Phone CHAR(11)
GO
--10. Create again the "POSTS" table.
CREATE TABLE Posts
(
	Id INT IDENTITY(1,1),
	CONSTRAINT PK_Posts_Id PRIMARY KEY (Id),
	[Name] NVARCHAR(20)
)
GO
--11. For the Name field of the "POSTS" table, you must set a limit on the position (professor,
--assistant professor, teacher or assistant).
--12. For the Name field of the "TEACHERS" table, specify a restriction in which to prohibit the
--presence of figures in the teacher's surname.
ALTER TABLE Teachers
ADD Surname NVARCHAR(20)
GO
--13. Add the IdPost (int) column to the "TEACHERS" table.
ALTER TABLE Teachers
ADD IdPost INT 
GO
--14. Associate the field IdPost table "TEACHERS" with the field Id of the table "POSTS".
ALTER TABLE Teachers
ADD CONSTRAINT FK_Teachers_IdPost 
FOREIGN KEY (IdPost) 
REFERENCES Posts(Id)
GO
--15. Fill both tables with data.
INSERT INTO Posts (Id, Name)
VALUES (1, N'Professor ');
INSERT INTO Posts(Id, Name)
VALUES (2, N'Docent ');
INSERT INTO Posts(Id, Name)
VALUES (3, N'Teacher');
INSERT INTO Posts (Id, Name)
VALUES (4, N'Assistant ');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (1, N'Sidorov ','0123456789', 1, NULL, 1070, 470, '01.09.1992');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (2, N'Ramishevsky','4567890123', 2,'4567890', 1110, 370, '09.09.1998');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (3, N'Horenko ','1234567890', 3, NULL, 2000, 230, '10.10.2001');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (4, N'Vibrovsky ','2345678901', 4, NULL, 4000, 170, '01.09.2003');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (5, N'Voropaev ', NULL, 4, NULL, 1500, 150, '02.09.2002');
INSERT INTO Teachers (Id, Name, Code, IdPost, phone, Salary, Rise, HireDate)
VALUES (6, N'Kuzintsev','5678901234', 3,'4567890', 3000, 270, '01.01.1991');
--16. Create a view:
--16.1. All job titles.
CREATE VIEW AllJobTitles 
AS 
SELECT P.[Name] AS [Post Name]
FROM Posts AS P
GO
SELECT * FROM AllJobTitles
GO
--16.2. All the names of teachers.
CREATE VIEW AllTeacherNames 
WITH ENCRYPTION
AS 
SELECT T.[Name] AS [Teacher Name]
FROM Teachers AS T
GO
SELECT * FROM AllTeacherNames 
GO
--16.3. The identifier, the name of the teacher, his position, the general s / n (sort by s \ n).
CREATE VIEW TeacherIdentifier
AS 
SELECT T.[Name] AS [Teacher Name] , T.Rise
FROM Teachers AS T
GO
SELECT * FROM TeacherIdentifier
GO
--16.4. Identification number, surname, telephone number (only those who have a phone
--number).
CREATE VIEW TeacherIdentificator2
AS 
SELECT T.Id AS [Identification number] , T.Surname,T.Phone
FROM Teachers AS T
WHERE T.Phone IS  NOT NULL
GO
SELECT * FROM TeacherIdentificator2
GO
--16.5. Surname, position, date of admission in the format [dd/mm/yy].
CREATE VIEW TeacherIdentificator3
AS 
SELECT T.Surname,T.Salary
FROM Teachers AS T
WHERE T.Phone IS  NOT NULL
GO
SELECT * FROM TeacherIdentificator3
GO
--16.6. Surname, position, date of receipt in the format [dd month_text yyyy].
CREATE VIEW TeacherIdentificator4
AS 
SELECT T.Surname,T.HireDate
FROM Teachers AS T
WHERE T.Phone IS  NOT NULL
GO
SELECT * FROM TeacherIdentificator4
GO