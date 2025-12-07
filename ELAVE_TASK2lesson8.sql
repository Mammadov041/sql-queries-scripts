--Database "Library"
USE Library  
--1. Select all publishers that have books published (3 methods - EXISTS, ANY, SOME).
SELECT * 
FROM Press AS P
WHERE P.Id = ANY (
	SELECT P2.Id
	FROM Press AS P2
	FULL OUTER JOIN Books AS B
	ON P2.Id = B.Id_Press
	WHERE B.Id_Press IS NOT NULL
)
SELECT * 
FROM Press AS P
WHERE P.Id = SOME (
	SELECT P2.Id
	FROM Press AS P2
	FULL OUTER JOIN Books AS B
	ON P2.Id = B.Id_Press
	WHERE B.Id_Press IS NOT NULL
)
SELECT * 
FROM Press AS P
WHERE EXISTS (
	SELECT * 
	FROM Press AS P2
	FULL OUTER JOIN Books AS B
	ON P2.Id = B.Id_Press
	WHERE B.Id_Press IS NOT NULL
)
GO
--2. Display the book with the maximum number of pages (2 ways - ALL, aggregate function).
SELECT * 
FROM Books AS B
WHERE B.Pages = ALL (
	SELECT B2.Pages 
	FROM Books AS B2
	WHERE B2.Pages = (
		SELECT TOP (1) MAX(B3.Pages)
		FROM Books AS B3
		GROUP BY B3.Pages
		ORDER BY B3.Pages DESC
	)
)
GO
--3. Select all teachers who did not take books in the library (2 methods - EXISTS or ANY, JOIN) .
SELECT * 
FROM Teachers AS T
WHERE T.Id = ANY (
	SELECT T2.Id
	FROM Teachers AS T2
	FULL OUTER JOIN T_Cards AS TC
	ON T.Id = TC.Id_Teacher
	FULL OUTER JOIN Books AS B
	ON TC.Id_Book = B.Id
	WHERE TC.Id_Book IS NULL
)
GO
--4. Choose the books that students and teachers took (2 ways - EXISTS or ANY, JOINs)
SELECT * 
FROM Books AS B
WHERE B.Id = ANY (
	SELECT B2.Id 
	FROM Books AS B2
	FULL OUTER JOIN T_Cards AS TC
	ON B2.Id = TC.Id_Book
	FULL OUTER JOIN S_Cards AS SC
	ON B2.Id = SC.Id_Book
	WHERE TC.Id_Book IS NOT NULL AND SC.Id_Book IS NOT NULL
)
GO
--5. Choose categories in which books were not taken.
SELECT * 
FROM Categories AS C
WHERE C.Id = ANY (
	SELECT C2.Id 
	FROM Categories AS  C2
	FULL OUTER JOIN Books AS B
	ON C2.Id = B.Id_Category
	FULL OUTER JOIN S_Cards AS SC
	ON B.Id = SC.Id_Book
	FULL OUTER JOIN T_Cards AS TC
	ON B.Id = TC.Id_Book
	WHERE TC.Id_Book IS NULL AND SC.Id_Book IS NULL
	
)
GO