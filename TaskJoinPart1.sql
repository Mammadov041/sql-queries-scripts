USE [Library]
GO
--1. Display books with the minimum number of pages issued by a particular publishing house.
--1. Hər Publisherin ən az səhifəli kitabını ekrana çıxarın
SELECT MIN(B.Pages)
FROM Books AS B INNER JOIN Authors AS A
ON B.Id_Author = A.Id
GROUP BY A.[Id]
GO
--2. Display the names of publishers who have issued books with an average number of pages larger than 100.	
--2. Publisherin ümumi çap etdiyi kitabların orta səhifəsi 100dən yuxarıdırsa, o Publisherləri ekrana çıxarın.
SELECT A.FirstName
FROM Authors AS A INNER JOIN Books AS B
ON A.Id = B.Id_Author
GROUP BY A.FirstName
HAVING (AVG(B.Pages) > 100)
GO
--3. Output the total amount of pages of all the books in the library issued by the publishing houses BHV and BINOM.
--3. BHV və BİNOM Publisherlərinin kitabların bütün cəmi səhifəsini ekrana çıxarın
SELECT SUM(B.Pages)
FROM Books AS B INNER JOIN Press AS P
ON B.Id_Press = P.Id
WHERE (P.[Name] IN ('BHV','BINOM'))
GO
--4. Select the names of all students who took books between January 1, 2001 and the current date.
--4. Yanvarın 1-i 2001ci il və bu gün arasında kitabxanadan kitab götürən bütün tələbələrin adlarını ekrana çıxarın
SELECT S.FirstName
FROM Students AS S INNER JOIN S_Cards AS SC
ON S.Id = SC.Id_Student
WHERE (SC.DateIn BETWEEN CAST('01/01/2001' AS DATE) AND GETDATE())
GO
--5. Find all students who are currently working with the book "Windows 2000 Registry" by Olga Kokoreva.
--5. Olga Kokorevanın  "Windows 2000 Registry" kitabı üzərində işləyən tələbələri tapın
SELECT *
FROM Students AS S INNER JOIN S_Cards AS SC
ON S.Id = SC.Id_Student
WHERE (SC.Id_Book = (
	SELECT B.Id 
	FROM Books AS B
	WHERE B.[Name] = 'Windows 2000 Registry'
	AND B.Id_Author = (
		SELECT A.Id 
		FROM Authors AS A
		WHERE (A.FirstName = 'Olga' AND A.LastName = 'Kokoreva')
		)
	)
)
GO
--6. Display information about authors whose average volume of books (in pages) is more than 600 pages.
--6. Yazdığı bütün kitabları nəzərə aldıqda, orta səhifə sayı 600dən çox olan Yazıçılar haqqında məlumat çıxarın.
SELECT A.Id AS [AUTHOR ID]
FROM Authors AS A INNER JOIN Books AS B
ON A.Id = B.Id_Author
GROUP BY A.Id
HAVING (AVG(B.Pages) > 600)
 GO
--7. Display information about publishers, whose total number of pages of books published by them is more than 700.
--7. Çap etdiyi bütün kitabların cəmi səhifə sayı 700dən çox olan Publisherlər haqqında ekrana məlumat çıxarın
SELECT P.[Name] AS [PUBLISHER NAMES]
FROM Press AS P INNER JOIN Books AS B
ON P.Id = B.Id_Press
GROUP BY P.[Name]
HAVING (SUM(B.Pages) > 700)
GO
--8. Display all visitors to the library (and students and teachers) and the books they took.
--8. Kitabxananın bütün ziyarətçilərini və onların götürdüyü kitabları çıxarın. 
SELECT S.FirstName AS [Firstname] , S.LastName AS[Lastname] , B.[Name] AS [Taken book]
FROM Students AS S INNER JOIN S_Cards AS SC
ON S.Id = SC.Id_Student
INNER JOIN Books AS B
ON B.Id = SC.Id_Book

UNION

SELECT T.FirstName , T.LastName  , B.[Name] AS [Taken book]
FROM Teachers AS T INNER JOIN T_Cards AS TC
ON T.Id = TC.Id_Teacher
INNER JOIN Books AS B
ON B.Id = TC.Id_Book
GO
--9. Print the most popular author (s) among students and the number of books of this author taken in the library.
--9. Studentlər arasında ən məşhur author(lar) və onun(ların) götürülmüş kitablarının sayını çıxarın
SELECT COUNT(SC.Id_Book) AS [Maximum count of book(s) taken by students], A.Id AS [AUTHOR ID] , A.FirstName +' '  + A.LastName AS [Author's Fullname]
FROM Books AS B 
INNER JOIN S_Cards AS SC
ON B.Id = SC.Id_Book
INNER JOIN Authors AS A
ON A.Id = B.Id_Author
WHERE B.Id IN (
	SELECT SC.Id_Book
	FROM Books AS B
	INNER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	GROUP BY SC.Id_Book
	HAVING COUNT(SC.Id_Book) =(
		SELECT TOP 1 COUNT(SC.Id_Book)
		FROM S_Cards AS SC
		GROUP BY SC.Id_Book
		ORDER BY COUNT(SC.Id_Book) DESC
	)
)
GROUP BY SC.Id_Book , A.Id,A.FirstName,A.LastName
GO
SELECT * FROM Authors
SELECT * FROM Books
SELECT * FROM S_Cards
--10. Print he most popular author (s) among the teachers and the number of books of this author taken in the library.
--10. Tələbələr arasında ən məşhur author(lar) və onun(ların) götürülmüş kitablarının sayını çıxarın.
SELECT COUNT(TC.Id_Book) AS [Maximum count of book(s) taken by students], A.Id AS [AUTHOR ID] , A.FirstName +' '  + A.LastName AS [Fullname]
FROM Books AS B 
INNER JOIN T_Cards AS TC
ON B.Id = TC.Id_Book
INNER JOIN Authors AS A
ON A.Id = B.Id_Author
WHERE B.Id IN (
	SELECT TC.Id_Book
	FROM Books AS B
	INNER JOIN T_Cards AS TC
	ON B.Id = TC.Id_Book
	GROUP BY TC.Id_Book
	HAVING COUNT(TC.Id_Book) =(
		SELECT TOP 1 COUNT(TC.Id_Book)
		FROM T_Cards AS TC
		GROUP BY TC.Id_Book
		ORDER BY COUNT(TC.Id_Book) DESC
	)
)
GROUP BY TC.Id_Book , A.Id,A.FirstName,A.LastName
GO