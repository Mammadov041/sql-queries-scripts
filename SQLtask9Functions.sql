USE Library
--1. Write a function that returns a list of books with the minimum number of pages issued by a particular publisher.
--1. Müəyyən Publisher tərəfindən çap olunmuş minimum səhifəli kitabların siyahısını çıxaran funksiya yazın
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
GO
--2. Write a function that returns the names of publishers who have published books with an average number of pages greater than N. The average number of pages is passed through the parameter.
--2. Orta səhifə sayı N-dən çox səhifəli kitab çap edən Publisherlərin adını qaytaran funksiya yazın. N parameter olaraq göndərilir.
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

DECLARE @NUM AS INT = 400
SELECT * FROM TASK2(@NUM)
GO
--3. Write a function that returns the total sum of the pages of all the books in the library issued by the specified publisher.
--3. Müəyyən Publisher tərəfindən çap edilmiş bütün kitab səhifələrinin cəmini tapan və qaytaran funksiya yazın.
CREATE FUNCTION TASK3(@press_id AS INT)
RETURNS INT 
AS
BEGIN
	DECLARE @RESULT AS INT = 0
	SET @RESULT = (
		SELECT SUM(B.Pages) 
		FROM Books AS B
		INNER JOIN Press AS P
		ON B.Id_Press = P.Id
		WHERE P.Id = @press_id
		GROUP BY P.Id
	)
	RETURN @RESULT
END

DECLARE @RESULT AS INT = 5
SELECT dbo.TASK3(@RESULT)
GO
--4. Write a function that returns a list of names and surnames of all students who took books between the two specified dates.
--4. Müəyyən iki tarix aralığında kitab götürmüş Studentlərin ad və soyadını list şəklində qaytaran funksiya yazın.
CREATE FUNCTION TASK4(@begin AS DATE,@end AS DATE)
RETURNS TABLE 
RETURN 
	SELECT S.FirstName , S.LastName
	FROM Students AS S
	INNER JOIN S_Cards AS SC
	ON S.Id = SC.Id_Student
	WHERE SC.DateIn BETWEEN @begin AND @end

DECLARE @begin_ AS DATE = '1/1/2000' , @end_ AS DATE = '1/1/2023'
SELECT * FROM dbo.TASK4(@begin_,@end_)
GO
--5. Write a function that returns a list of students who are currently working with the specified book of a certain author.
--5. Müəyyən kitabla hal hazırda işləyən bütün tələbələrin siyahısını qaytaran funksiya yazın.
CREATE FUNCTION TASK5 ()
RETURNS TABLE 
RETURN 
	SELECT * 
	FROM Students AS S
	WHERE S.Id = ANY (
		SELECT S2.Id
		FROM Students AS S2
		INNER JOIN S_Cards AS SC
		ON S2.Id = SC.Id_Student
		WHERE SC.DateIn IS NULL
	)

SELECT * FROM TASK5()
GO
--6. Write a function that returns information about publishers whose total number of pages of books issued by them is greater than N.
--6. Çap etdiyi bütün səhifə cəmi N-dən böyük olan Publisherlər haqqında informasiya qaytaran funksiya yazın.
CREATE FUNCTION TASK6(@N AS INT)
RETURNS TABLE
RETURN
SELECT *
FROM Press AS P
WHERE P.Id = ANY (
	SELECT P2.Id
	FROM Press AS P2
	INNER JOIN Books AS B
	ON P2.Id = B.Id_Press
	GROUP BY P2.Id
	HAVING SUM(B.Pages) > @N
)

DECLARE @NUM AS INT = 150
SELECT * FROM TASK6(@NUM)
GO
--7. Write a function that returns information about the most popular author among students and about the number of books of this author taken in the library.
--7.Studentlər arasında Ən popular avtor və onun götürülmüş kitablarının sayı haqqında informasiya verən funksiya yazın 
CREATE FUNCTION MostPopularAuthorAmongStudents()
RETURNS TABLE 
RETURN 
	SELECT A.FirstName AS [name of author],COUNT(B.Id) AS [book count]
	FROM Authors AS A
	INNER JOIN Books AS B
	ON A.Id = B.Id_Author
	INNER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	GROUP BY A.FirstName
	HAVING COUNT(B.Id) = (
		SELECT TOP (1) COUNT(B.Id)
		FROM Books AS B
		INNER JOIN S_Cards AS SC
		ON B.Id = SC.Id_Book
		GROUP BY B.Id
		ORDER BY COUNT(B.Id) DESC
	)

SELECT * FROM dbo.MostPopularAuthorAmongStudents()
Go
--8. Write a function that returns a list of books that were taken by both teachers and students.
--Studentlər və Teacherlər (hər ikisi) tərəfindən götürülmüş (ortaq - həm onlar həm bunlar) kitabların listini qaytaran funksiya yazın.

CREATE FUNCTION TASK8()
RETURNS TABLE 
RETURN 
	SELECT * 
	FROM Books AS B
	WHERE B.Id = ANY (
		SELECT B2.Id
		FROM Books AS B2
		INNER JOIN S_Cards AS SC
		ON B2.Id = SC.Id_Book
		INNER  JOIN T_Cards AS TC
		ON B2.Id = TC.Id_Book
	)

SELECT * FROM dbo.TASK8()
GO
--9. Write a function that returns the number of students who did not take books.
--9. Kitab götürməyən tələbələrin sayını qaytaran funksiya yazın.
CREATE FUNCTION TASK9()
RETURNS INT 
AS
BEGIN 
	DECLARE @RESULT AS INT = 0

	SET @RESULT = (
		SELECT COUNT(*)
		FROM Students AS S
		FULL OUTER JOIN S_Cards AS SC
		ON S.Id = SC.Id_Student
		WHERE SC.Id IS NULL
	)
	RETURN @RESULT
END

PRINT dbo.Task9()
GO
--10. Kitabxanaçılar və onların verdiyi kitabların sayını qaytaran funksiya yazın.
--10. Write a function that returns a list of librarians and the number of books issued by each of them.
CREATE FUNCTION TASK10()
RETURNS TABLE 
AS
RETURN 
    SELECT L.FirstName, 
           COUNT(SC.Id_Lib) + COUNT(TC.Id_Lib) AS [TotalBooks]
    FROM Libs AS L
    LEFT JOIN S_Cards AS SC ON L.Id = SC.Id_Lib
    LEFT JOIN T_Cards AS TC ON L.Id = TC.Id_Lib
    GROUP BY L.FirstName;


SELECT * FROM dbo.TASK10()
