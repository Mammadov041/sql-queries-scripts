USE [MASTER]
GO
CREATE DATABASE Lesson3Practice
GO
USE Lesson3Practice
GO
CREATE TABLE Students
(
	Id int PRIMARY KEY IDENTITY(1,1) ,
	[Name] nvarchar(50) NOT NULL,
	Surname nvarchar(50) NULL ,
	Gender bit DEFAULT 1 NULL,
	[Group] nvarchar(25) DEFAULT N'3_22_5' 
	CHECK([Group] IN (N'3_22_4',N'3_22_5',N'3_22_6')) ,
	Birthdate date NOT NULL
)
--------------------------------------------------------
GO
ALTER TABLE Students
ADD Fathername nvarchar(20)
GO
ALTER TABLE Students
DROP COLUMN Fathername
GO
ALTER TABLE Students
ADD Score tinyint NULL CHECK(Score >= 1 AND Score <= 12)
GO
ALTER TABLE Students
ALTER COLUMN Score int
GO
ALTER TABLE Students
ALTER COLUMN [Name] ntext
GO
ALTER TABLE Students
ADD CONSTRAINT CK_Students_Score CHECK(Score >= 1 AND Score <= 12)
GO
ALTER TABLE Students
ADD CHECK (Score >= 1 AND Score <= 12)
GO
ALTER TABLE Students
ADD DEFAULT 1 FOR Score
GO
ALTER TABLE Students
ADD CONSTRAINT DF_Students_Score DEFAULT 1 FOR Score
GO
ALTER TABLE Students
DROP CONSTRAINT DF_Students_Score
GO
DELETE Students
GO
TRUNCATE TABLE Students
GO
