USE Library
GO
ALTER PROCEDURE usp_TakenBooks
AS
BEGIN
	SELECT CONCAT(S.FirstName,' ',S.LastName) AS [Full name] , B.Name AS [Book name]
	FROM  Students AS S INNER JOIN S_Cards AS SC
	ON S.Id = SC.Id_Student
	INNER JOIN Books AS B
	ON SC.Id_Book = B.Id
	WHERE SC.DateIn IS NULL
END
GO
EXEC usp_TakenBooks
GO
EXECUTE usp_TakenBooks
GO
usp_TakenBooks
GO
EXEC sp_helptext  usp_TakenBooks

ALTER PROCEDURE usp_TakenBooks @group_name AS NVARCHAR(15) , @s_count AS INT OUTPUT
AS
BEGIN
	SELECT CONCAT(S.FirstName,' ',S.LastName) AS [Full name] , B.Name AS [Book name] , G.[Name]
	FROM  Students AS S INNER JOIN S_Cards AS SC
	ON S.Id = SC.Id_Student
	INNER JOIN Books AS B
	ON SC.Id_Book = B.Id
	JOIN Groups AS G
	ON S.Id_Group = G.Id
	WHERE SC.DateIn IS NULL AND G.Name = @group_name

	SET @s_count = 15
	RETURN -1
END
GO

SELECT*FROM Students
SELECT * FROM Groups

DECLARE @GROUP AS NVARCHAR(10) = '18P2' , @COUNT AS INT =  14 , @ERRORCODE AS INT
EXEC @ERRORCODE = usp_TakenBooks @group_name = @GROUP , @s_count = @COUNT OUTPUT
SELECT @COUNT
SELECT @ERRORCODE

GO

-- TASK 1 : EDEDIN FACTORIALINI TAPAN SP YAZIN .
CREATE PROC FindFactorial @num AS INT = 1
AS
BEGIN
	IF @num < 0
		PRINT 'MENFI EDEDIN FACTORIALI OLMUR !'
	ELSE 
		BEGIN
			DECLARE @result AS BIGINT = 1
			WHILE @num > 0 
				BEGIN
					SET @result *= @num
					SET @num -= 1
				END
			PRINT CONCAT ('RESULT IS : ',@result)
		END
END
GO
EXEC FindFactorial @num =6
GO
-- TASK 2 : 
ALTER PROC usp_LazyStudents @count_of_students AS INT OUTPUT 
AS
SET NOCOUNT ON
BEGIN
	SELECT S.Id AS [Student ID],CONCAT(S.FirstName,' ',S.LastName) AS [Fullname]
	FROM Students AS S
	LEFT OUTER JOIN S_Cards AS SC
	ON S.Id = SC.Id_Student
	LEFT OUTER JOIN Books AS B
	ON SC.Id_Book = B.Id
	WHERE SC.Id_Book IS NULL

	SET @count_of_students = @@ROWCOUNT
END
GO
DECLARE @count AS INT
EXEC usp_LazyStudents @count OUTPUT 
SELECT @count
GO
------------------------------------------------------------------------------------------------
-- SCALAR FUNCTIONS 
ALTER FUNCTION CountBooksForReturn()
RETURNS INT 
AS 
BEGIN
	DECLARE @COUNT AS INT = 0
	
	SELECT @COUNT = COUNT(*) FROM S_Cards AS SC
	WHERE SC.DateIn IS NULL 

	RETURN @COUNT
END

DECLARE @COUNT AS INT = 0
EXEC @COUNT = dbo.CountBooksForReturn
PRINT @COUNT

SELECT dbo.CountBooksForReturn()

GO
ALTER FUNCTION CountBooksForReturn(@stud_id INT)
RETURNS INT 
AS 
BEGIN
	DECLARE @COUNT AS INT = 0
	
	SELECT @COUNT = COUNT(*) FROM S_Cards AS SC
	WHERE SC.DateIn IS NULL AND SC.Id_Student = @stud_id

	RETURN @COUNT
END

DECLARE @COUNT AS INT = 0
EXEC @COUNT = dbo.CountBooksForReturn 5
PRINT @COUNT

SELECT dbo.CountBooksForReturn(5)
GO

-- FUNCTION TASK 1 : 
CREATE FUNCTION FindMinPageBooksByPress(@press_id AS INT)
RETURNS TABLE 
RETURN
SELECT * 
FROM Books AS B
WHERE B.Id = ANY (
	SELECT B2.Id
	FROM Books AS B2
	INNER JOIN Press AS P
	ON B.Id_Press = P.Id
	WHERE P.Id = @press_id
	GROUP BY B2.Id
	HAVING MIN(B2.Pages) = (
		SELECT TOP (1) MIN(B3.Pages)
		FROM Books AS B3
		GROUP BY B3.Pages
		ORDER  BY MIN(B3.Pages) 
	)
)
DECLARE @PRESS_ID AS INT = 4
SELECT * FROM dbo.FindMinPageBooksByPress(@PRESS_ID)
-- FUNCTION TASK 2 : 

CREATE FUNCTION TASK2(@N AS INT)
RETURNS TABLE
RETURN
SELECT P.[Name] AS [Publisher Name]
FROM Press AS P
WHERE P.Id = ANY (
	SELECT P2.Id
	FROM Press AS P2
	INNER JOIN Books AS B
	ON P2.Id = B.Id_Press
	GROUP BY P2.Id
	HAVING AVG(B.Pages) > @N
)
GO
DECLARE @NUM AS INT = 400
SELECT * FROM TASK2(@NUM)