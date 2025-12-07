---- PRACTICE _-------
--Practics  
--1. telebeler ve muellimler arasinda (eyni zamanda) Goturulub qaytarilmayan kitablari Table formasinda return eden funksiya yazin
USE Library
CREATE FUNCTION TASK1()
RETURNS TABLE
RETURN 
	SELECT B.Id,B.[Name]
	FROM Books AS B
	FULL OUTER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	FULL OUTER JOIN T_Cards AS TC
	ON B.Id = TC.Id_Book
	WHERE TC.Id_Book IS NULL AND SC.Id_Book IS NULL
	GROUP BY B.Id,B.[Name]


--2. telebeler ve muellimler arasinda (eyni zamanda) Goturulub qaytarilmayan kitablarin sayini return eden funksiya
USE Library
CREATE FUNCTION TASK2()
RETURNS INT
AS
BEGIN
	DECLARE @count_teacher_book AS INT 
	DECLARE @count_student_book AS INT 

	SET @count_teacher_book = (
		SELECT COUNT(*) 
		FROM Books AS B
		JOIN T_Cards AS TC
		ON B.Id = TC.Id_Book
		WHERE TC.DateIn IS NULL
	)

	SET @count_student_book = (
		SELECT COUNT(*) 
		FROM Books AS B
		JOIN S_Cards AS SC
		ON B.Id = SC.Id_Book
		WHERE SC.DateIn IS NULL
	)

	RETURN @count_student_book + @count_teacher_book

END

--
--3. telebeler ve muellimler arasinda (eyni zamanda) Goturulmus  en mehsur bir kitabi table formasinda return eden funksiya
use Library
CREATE VIEW STUDENTSANDTECAHERS
AS 
SELECT DISTINCT S.Id, S.FirstName,B.[Name],B.Id AS BookId FROM STUDENTS AS S
INNER JOIN S_Cards AS SC ON SC.Id_Student=S.Id
INNER JOIN BOOKS AS B ON B.Id=SC.Id_Book
WHERE SC.DateIn IS NULL
UNION
SELECT DISTINCT T.Id, T.FirstName,B.[Name],B.Id FROM Teachers AS T
INNER JOIN T_Cards AS TC ON TC.Id_Teacher=T.Id
INNER JOIN BOOKS AS B ON B.Id=TC.Id_Book
WHERE TC.DateIn IS NULL

CREATE FUNCTION FAMOUSBOOK()
RETURNS TABLE
RETURN
(
SELECT TOP 1 WITH TIES BookId,COUNT(BookId) AS BookCount FROM STUDENTSANDTECAHERS
GROUP BY STUDENTSANDTECAHERS.BookId
ORDER BY BookCount DESC
)

SELECT * FROM  FAMOUSBOOK()

GO


--4. Liblary -de umumilikde nece muellim ve telebe (eyni zamanda) olduqunu retunr eden funksiya(sayini)
CREATE FUNCTION TASK4()
RETURNS INT 
AS 
BEGIN
	DECLARE @count_of_students AS INT 
	DECLARE @count_of_teachers AS INT 

	SET @count_of_teachers = (
		SELECT COUNT(*)
		FROM Teachers AS T
		INNER JOIN T_Cards AS TC
		ON T.Id = TC.Id_Teacher
	)

	SET @count_of_students = (
		SELECT COUNT(*)
		FROM Students AS S
		INNER JOIN S_Cards AS SC
		ON S.Id = SC.Id_Student
	
	)
	RETURN @count_of_teachers + @count_of_students
END

--5. Liblary-de  olan telebe ve muellimleri eyni anda sorgulayan View Yazin . netice olaraq bir table -da butun muellim ve telebeler olmalidir.
 CREATE FUNCTION TASK5()
 RETURNS TABLE
 RETURN 
 SELECT * FROM Teachers AS T
 WHERE T.Id = ANY (
	SELECT T2.Id
	FROM Teachers AS T2
	INNER JOIN T_Cards AS TC
	ON T2.Id = TC.Id_Teacher
 )
 UNION
 SELECT * FROM Students AS S
 WHERE S.Id = ANY (
	SELECT S2.Id
	FROM Students AS S2
	INNER JOIN S_Cards AS SC
	ON S2.Id = SC.Id_Student
 )
 
--6. En cox kitab oxuyan faculteni (bir fakulte) sorgulayan view yazin. (telebe kartina gore yazin)

SELECT * FROM Faculties AS F 
WHERE F.Id =  (
	SELECT TOP (1) F2.Id 
	FROM Faculties AS F2
	INNER JOIN Groups AS G
	ON G.Id_Faculty = F2.Id
	INNER JOIN Students AS S
	ON S.Id_Group = G.Id
	INNER JOIN S_Cards AS SC
	ON S.Id = SC.Id_Student
	GROUP BY F2.Id
	ORDER BY COUNT(F2.Id) DESC
)

--7. hec kitabi oxunmayan neshriyatlari sorgulayan view yazin (telebe kartina gore yazin)
CREATE VIEW TASK77
AS
	SELECT * FROM Press AS P
	WHERE P.Id = ANY (
		SELECT P2.Id
		FROM Press AS P2
		JOIN Books AS B
		ON B.Id_Press = P2.Id
		FULL JOIN S_Cards AS SC
		ON SC.Id_Book = B.Id
		WHERE SC.Id_Book IS NULL
	)
SELECT * FROM TASK77

--8. kitabi hec oxunmamis authorlari  sorgulayan view yazin (telebe kartina gore yazin)
CREATE VIEW TASK88
AS
SELECT * 
FROM Authors AS A
WHERE A.Id = ANY(
	SELECT A2.Id 
	FROM Authors AS A2
	INNER JOIN Books AS B
	ON A2.Id = B.Id_Author
	FULL JOIN S_Cards AS SC
	ON SC.Id_Book = B.Id
	WHERE SC.Id_Book IS NULL
)


--9. eN COX KITAB VERmish kitabxanacilari retun eden funksiya yazin (Table formasinda) (hem telebe kartini hemde Teacher kartini nezere alin)
 

 CREATE FUNCTION TASK99()
 RETURNS @RESULT TABLE (Id INT ,FirstName  NVARCHAR(15),LastName  NVARCHAR(25),CountOfBooksReturned INT NULL)
 AS
 BEGIN
	INSERT INTO @RESULT
	SELECT L.Id,L.FirstName,L.LastName
	FROM Libs AS L 
	INNER JOIN S_Cards AS SC
	ON SC.Id_Lib = L.Id


	INSERT INTO @RESULT
	SELECT L.Id,L.FirstName,L.LastName
	FROM Libs AS L 
	INNER JOIN T_Cards AS TC
	ON TC.Id_Lib = L.Id

	INSERT INTO @RESULT
	SELECT  R.Id,R.FirstName,R.LastName,SUM(R.CountOfBooksReturned)
	FROM @RESULT  AS R
	GROUP BY R.Id,R.FirstName,R.LastName
	ORDER BY SUM(R.CountOfBooksReturned) DESC

	RETURN
 END

--10. funksiya parametr olaraq id  qebul edir. o id-li kitabxanacinin tehfil verdiyi kitablarin sayini return edin.(Teacher kartini nezere alin)
 
 CREATE FUNCTION TASK10(@id INT)
 RETURNS INT 
 AS
 BEGIN
	DECLARE @result AS INT 
	SET @result = (
		SELECT COUNT(*)
		FROM Libs AS L
		INNER JOIN T_Cards AS TC
		ON TC.Id_Lib = L.Id
		WHERE L.Id = @id
	)
	RETURN @result
 END
--11. Northwind- uzerinde
--	en cox Sifarishi olan Customeri tapan view yazin
USE Northwind
SELECT * 
FROM Customers AS C
WHERE C.CustomerID = (
	SELECT TOP (1) O.CustomerID 
	FROM Orders AS O
	GROUP BY O.CustomerID
	ORDER BY COUNT(O.CustomerID) DESC
)



--12. Northwind- uzerinde
--	Herbir customerin butun siparislerinin umumi odenishini tapan view yazin
USE Northwind
SELECT C.CustomerID,C.[ContactName],SUM(O.Freight) AS [TOTAL SUM OF ORDERS]
FROM Customers AS C
INNER JOIN Orders AS O
ON O.CustomerID = C.CustomerID
GROUP BY C.CustomerID,C.ContactName