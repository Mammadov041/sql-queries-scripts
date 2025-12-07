USE Library
--1. SP "Factorial". SP calculates the factorial of a given number. (5! = 1 * 2 * 3 * 4 * 5 = 120 ) 
--(the factorial of a negative number does not exist).
--1.  SP “Factorial”. SP verilən rəqəmin faktorialını hesablayır. (mənfi ədədin faktorialı olmur, nəzərə alın)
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
		END
		PRINT CONCAT ('RESULT IS : ',@result)
END
GO
EXEC FindFactorial @num =6
GO


--2. SP "Lazy Students." SP displays students who never took books in the library and through the output parameter returns the number of these students.
--2. SP “Lazy Students”. SP heç vaxt kitab götürməyən tələbələri göstərir və output parametrlə bu tələbələrin sayını qaytarır
USE[Library]
GO
CREATE PROC usp_LazyStudents @count_of_students AS INT OUTPUT 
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

--3. SP "Books on the criteria." SP displays a list of books that matching criterion: the author's name, surname, subject, category. In addition, the list should be sorted by the column number specified in the 5th parameter, in the direction indicated in parameter 6. Columns: 1) book identifier, 2) book title, 3) surname and name of the author, 4) topic, 5) category.
--3. SP "Books on the criteria". SP verilən kriteriyalara uygun olan kitapların listini göstərir : author name, surname , subject, category. Əlavə olaraq list verilən 5-ci parametrə görə sort olunmalıdır, 6cı parametrdə isə hansı istiqamətdə sort olunacağı qeyd olunur.
--5ci parametr üçün göndərilə biləcək rəqəmlər (sütunlar) : 1) book identifier, 2) book title, 3) surname and name of the author, 4) topic, 5) category.
CREATE PROC usp_BooksOnCriteria @author_name AS NVARCHAR(10) , @author_surname AS NVARCHAR(15) 
, @theme AS NVARCHAR(15) , @category_name AS NVARCHAR(20) 
AS
BEGIN
	SELECT *
	FROM Books AS B
	WHERE B.Id = ANY (
		SELECT B.Id
		FROM Books AS B2
		INNER JOIN Categories AS C
		ON B2.Id_Category = C.Id
		INNER JOIN Authors AS A 
		ON B2.Id_Author = A.Id
		INNER JOIN Themes AS T
		ON B2.Id_Themes = T.Id
		WHERE A.FirstName = @author_name 
		AND A.LastName = @author_surname AND T.[Name] = @theme 
		AND C.[Name] = @category_name
	)
END
EXEC usp_BooksOnCriteria 'Name' , 'Surname' , 'Theme' , 'Category Name'

SELECT * FROM Books
--4. SP "Adding a student." SP adds a student and a group. If the group with this name exists, specify the Id of the group in Id_Group. If this name does not exist: first add the group and then the student. Note that the group names are stored in uppercase, but no one guarantees that the user will give the name in uppercase.
--4. SP "Adding a student". SP tələbə və grup əlavə edir. Əgər eyni adlı qrup varsa, bu halda Tələbənin İd_Group sütununa həmin köhnə qrupun İd-si yazılır. Əgər qrup adı yoxdursa onda ilkin olaraq grup daha sonra tələbə əlavə olunur. Əlavə olaraq nəzərə alın ki grup adları UPPERCASE ilə verilənlər bazasında saxlanılır, amma heç kim zəmanət vermir ki, Procedure çağıran şəxs onu UPPERCASE göndərəcək. 
CREATE PROC usp_AddingGroupStudent @group_name AS NVARCHAR(10) ,@faculy_id AS INT ,
@student_id AS INT , @student_firstname AS NVARCHAR(15) , @student_lastname AS NVARCHAR(25) , @term AS INT 
AS 
BEGIN
	DECLARE @group_id_student AS INT  , @group_id AS INT , @count_of_groups AS INT 

	IF EXISTS (
		SELECT G.[Name]
		FROM Groups AS G
		WHERE G.[Name] = @group_name
	)
	BEGIN
		SET @group_id = (
			SELECT G.[Id]
			FROM Groups AS G
			WHERE G.[Name] = @group_name
		)

		INSERT INTO Students
		VALUES(@student_id,@student_firstname,@student_lastname,@group_id,@term)
	END

	ELSE
		BEGIN
			SET @count_of_groups = (
				SELECT COUNT(*)
				FROM Groups
			)

			SET @group_id = @count_of_groups + 2

			INSERT INTO Groups
			VALUES(@group_id,@group_name,@faculy_id)

			INSERT INTO Students
			VALUES(@student_id,@student_firstname,@student_lastname,@group_id,@term)
		END
END

EXEC usp_AddingGroupStudent 'GROUP' , 2 /* - FACULTY ID*/ , 42  /* - STUDENT ID*/ ,'JAVID','ATAMOGLANOV' , 4 -- CU KURS
SELECT * FROM Groups
SELECT * FROM Students

GO

--5. SP "Purchase of popular books." SP chooses the top 5 most popular books (among students and teachers simultaneously) and buys another 3 copies of every book.
--5. SP "Purchase of popular books". SP təəbələr və müəlimlər arasında (eyni zamanda) məşhur olan 5 kitabı tapır, və o kitabların hər birindən 3 ədəd alır.

CREATE PROC usp_PurchaseOfPopularBooks 
AS
BEGIN
	CREATE TABLE PurchaseOfPopularBooks(
		Id INT IDENTITY(1,1),
		CONSTRAINT PK_PurchaseOfPopularBooks PRIMARY KEY (Id),
		Book_Id INT NOT NULL ,
		[Name] NVARCHAR(100) NOT NULL,
		CountOfBookWhichWasTakenByStudentsAndTeachers INT NOT NULL
	)

	INSERT INTO PurchaseOfPopularBooks
	SELECT B.Id,B.[Name],COUNT(SC.Id_Book) AS [Count of Books which was taken by students]
	FROM Books AS B
	INNER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	WHERE B.Id = ANY (
		SELECT TOP (5) SC2.Id_Book
		FROM Books AS B2
		INNER JOIN S_Cards AS SC2
		ON B2.Id = SC2.Id_Book
		GROUP BY SC2.Id_Book
		ORDER BY COUNT(SC2.Id_Book) DESC
	)
	GROUP BY B.Id,B.[Name]




	INSERT INTO PurchaseOfPopularBooks
	SELECT B.Id,B.[Name],COUNT(TC.Id_Book) AS [Count of Books which was taken by teachers]
	FROM Books AS B
	INNER JOIN T_Cards AS TC
	ON B.Id = TC.Id_Book
	WHERE B.Id = ANY (
		SELECT TOP (5) TC2.Id_Book
		FROM Books AS B2
		INNER JOIN T_Cards AS TC2
		ON B2.Id = TC2.Id_Book
		GROUP BY TC2.Id_Book
		ORDER BY COUNT(TC2.Id_Book) DESC
	)
	GROUP BY B.Id,B.[Name]


	
	PRINT 'TABLE WAS CREATED . (INSERTED TOP 5 BOOKS AMONG TEACHERS AND STUDENTS ) !'

	SELECT TOP (5) PB.Book_Id,PB.[Name] , SUM(PB.CountOfBookWhichWasTakenByStudentsAndTeachers) AS [TOP 5 POPULAR BOOK COUNT AMONG TEACHERS AND STUDENTS] 
	FROM PurchaseOfPopularBooks AS PB
	GROUP BY PB.Book_Id,PB.[Name]
	ORDER BY SUM(PB.CountOfBookWhichWasTakenByStudentsAndTeachers) DESC
END

EXEC usp_PurchaseOfPopularBooks

GO
--6. SP "Getting rid of unpopular books." SP chooses top 5 non-popular books and gives half to another educational institution.
--6. SP "Getting rid of unpopular books". SP 5 popular olmayan kitabları seçir və onların yarısını başqa təhsil müəsisəsinə verir.
CREATE PROC usp_PurchaseOfUnpopularBooks
AS
BEGIN
	CREATE TABLE PurchaseOfUnpopularBooks(
		Id INT IDENTITY(1,1),
		CONSTRAINT PK_PurchaseOfUnpopularBooks PRIMARY KEY (Id),
		Book_Id INT NOT NULL ,
		[Name] NVARCHAR(100) NOT NULL,
		CountOfBookWhichWasTakenByStudentsAndTeachers INT NOT NULL
	)

	INSERT INTO PurchaseOfUnpopularBooks
	SELECT B.Id,B.[Name],COUNT(SC.Id_Book) AS [Count of Books which was taken by students]
	FROM Books AS B
	INNER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	WHERE B.Id = ANY (
		SELECT TOP (5) SC2.Id_Book
		FROM Books AS B2
		INNER JOIN S_Cards AS SC2
		ON B2.Id = SC2.Id_Book
		GROUP BY SC2.Id_Book
		ORDER BY COUNT(SC2.Id_Book) ASC
	)
	GROUP BY B.Id,B.[Name]




	INSERT INTO PurchaseOfUnpopularBooks
	SELECT B.Id,B.[Name],COUNT(TC.Id_Book) AS [Count of Books which was taken by teachers]
	FROM Books AS B
	INNER JOIN T_Cards AS TC
	ON B.Id = TC.Id_Book
	WHERE B.Id = ANY (
		SELECT TOP (5) TC2.Id_Book
		FROM Books AS B2
		INNER JOIN T_Cards AS TC2
		ON B2.Id = TC2.Id_Book
		GROUP BY TC2.Id_Book
		ORDER BY COUNT(TC2.Id_Book) ASC
	)
	GROUP BY B.Id,B.[Name]


	
	PRINT 'TABLE WAS CREATED . (INSERTED TOP 5 BOOKS AMONG TEACHERS AND STUDENTS ) !'

	SELECT TOP (5) UB.Book_Id,UB.[Name] , SUM(UB.CountOfBookWhichWasTakenByStudentsAndTeachers) AS [TOP 5 UNPOPULAR BOOK COUNT AMONG TEACHERS AND STUDENTS]
	FROM PurchaseOfUnpopularBooks AS UB
	GROUP BY UB.Book_Id,UB.[Name]
	ORDER BY SUM(UB.CountOfBookWhichWasTakenByStudentsAndTeachers) ASC
END

EXEC usp_PurchaseOfUnpopularBooks

GO

--7. SP "A student takes a book." SP gets Id of a student and Id of a book. Check the quantity of books in table Books (if quantity > 0). Check how many books a student has now. If there are 3-4 books, then we issue a warning, and if there are already 5 books, then we do not give him a new book. If a student can take this book, then add rows in table S_Cards and update column quantity in table Books.
ALTER PROC TASK7   @s_card_id AS INT ,@student_id AS INT , @book_id AS INT ,@id_library AS INT
AS
BEGIN
	SET NOCOUNT ON
	DECLARE @book_count AS INT
	
	SELECT COUNT(*)
	FROM Books AS B
	WHERE B.Id = @book_id

	SET @book_count = @@ROWCOUNT
	DECLARE @student_taken_book_count AS INT 
	PRINT @@ROWCOUNT

	IF @book_count > 0
		BEGIN
			SET @student_taken_book_count = 
			(
				SELECT COUNT(SC.Id_Student) 
				FROM S_Cards AS SC 
				WHERE SC.Id_Student = @student_id
				GROUP BY SC.Id_Student
			)
			PRINT @student_taken_book_count

			IF @student_taken_book_count < 5 OR @student_taken_book_count IS NULL
				BEGIN
					IF @student_taken_book_count IN (3,4)
						BEGIN
							PRINT CONCAT('Student by ',@student_id,' has limited with taken book this is the last book you will take from library !')
						END
					ELSE 
						BEGIN
							PRINT CONCAT('Student by ',@student_id,' taked book succesfully !')
						END
					INSERT INTO S_Cards
					VALUES(@s_card_id,@student_id,@book_id,GETDATE(),NULL,@id_library)

					-- UPDATING BOOKS TABLE 
					UPDATE Books 
					SET Quantity -= 1
					WHERE Books.Id = @book_id
					-- 
				END
			ELSE 
				BEGIN
					PRINT CONCAT('Student by ',@student_id,' has limited with book count ! can not take !')
				END
		END

	ELSE 
		BEGIN
			PRINT 'There is no book in library !'
		END
END


 -- BIRINCI PARAMETER S_CARD - IN ID SIDI , 2- CI : STUDENT ID , 3 - CU BOOK ID , 4 CU : LIBRARY ID YOXSA INSERT
 -- QEYRI MUMKUNDUR 
EXEC TASK7 20 , 2 , 1, 2

SELECT * FROM Books
SELECT * FROM S_Cards


--8. SP "Teacher takes the book."
--								MUELLIM BU TASK BOSHDUR YOXDUR 


--9. SP "The student returns the book." SP receives Student's Id and Book's Id.
-- In the table S_Cards information is entered about the return of the book. 
--Also you need to add quantity in table Books. If the student has kept the book for more than a year, then he is fined.
ALTER PROC ReturnBook @student_id AS INT , @book_id AS INT 
AS
BEGIN
	DECLARE @date_in AS DATE = (
		SELECT SC.DateIn 
		FROM S_Cards AS SC
		WHERE SC.Id_Student = @student_id AND SC.Id_Book = @book_id
	)


	DECLARE @date_out AS DATE = (
		SELECT SC.DateOut
		FROM S_Cards AS SC
		WHERE SC.Id_Student = @student_id AND SC.Id_Book = @book_id
	)

	IF @date_out IS NOT NULL AND @date_in IS NULL 
		PRINT 'KITABI QAYTAR AY SAGIRD !'
	ELSE IF YEAR(@date_in) - YEAR(@date_out) >= 1
		PRINT '1 ILDEN COXDUR KITAB SIZDEDIR QAYTARIN ! '
	ELSE IF YEAR(@date_in) - YEAR(@date_out) < 1
		PRINT 'HER SEY QAYDASINDADIR : )'
	ELSE 
		PRINT 'BU SAGIRD KITAB GOTURMEYIBDI'
	
END

EXEC ReturnBook 3, 1
GO




--10. SP "Teacher returns book". 
--								MUELLIM BU TASK BOSHDUR YOXDUR 

