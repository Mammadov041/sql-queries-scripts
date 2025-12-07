-- Join 

-- IMPLICIT (WITH WHERE) - OLD VERSION 
-- EXPLICIT (WITH JOIN ) - NEW VERSION


-- HORIZONTAL JOIN 
-- VERTICAL JOIN 

-- *** HORIZONTAL JOIN *** --
	-- CROSS JOIN -- 
	-- INNER JOIN -- 
	-- OUTER JOIN --
		--LEFT {OUTER} JOIN--
		-- RIGHT {OUTER} JOIN--
		-- FULL {OUTER} JOIN --
----------------------------------------------------------------------------------------------------------------------------------------------------------------

-- CROSS JOIN ==> WHERE ile edilen sorgudaki kimi netice verir isleme prinsipleri demek olarki eynidir ! 

USE [Library]
GO
-- OLD VERSION 
SELECT * 
FROM Books,Authors
GO
-- CROSS JOIN 
SELECT * 
FROM Books CROSS JOIN Authors
WHERE BOOKS.Id = AUTHORS.Id
GO
-- INNER JOIN 
SELECT * 
FROM Books INNER JOIN Authors ON Books.Id_Author = Authors.Id
INNER JOIN Press ON Books.Id_Press = Press.Id
GO
SELECT Books.[Name], Books.Comment , Authors.FirstName + ' ' + Authors.LastName AS [Full author name]
FROM Books INNER JOIN Authors ON Books.Id_Author = Authors.Id
INNER JOIN Press ON Books.Id_Press = Press.Id
WHERE Authors.FirstName LIKE('a%')

-- LEFT JOIN 
SELECT * FROM Students 
LEFT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student

SELECT * FROM Students 
LEFT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student
WHERE S_Cards.Id IS NOT  NULL

SELECT * FROM Students 
LEFT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student
WHERE S_Cards.Id IS NULL


-- RIGHT JOIN 
SELECT * FROM Students  
RIGHT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student

SELECT * FROM Students 
RIGHT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student
WHERE S_Cards.Id IS NOT  NULL

SELECT * FROM Students 
RIGHT OUTER JOIN S_Cards ON Students.Id = S_Cards.Id_Student
WHERE S_Cards.Id IS NULL

-- FULL JOIN 
SELECT * FROM Students 
FULL OUTER JOIN Groups
ON Students.Id_Group = Groups.Id

-- FULL JOIN 
SELECT * FROM Students 
FULL OUTER JOIN Groups
ON Students.Id_Group = Groups.Id
WHERE Students.Id_Group IS  NULL OR Groups.Id IS  NULL

SELECT * FROM Students
WHERE Students.Id = SOME (
	SELECT Students.Id 
	FROM Students
	WHERE Students.FirstName LIKE 'o%'
)
GO
SELECT * FROM Students
WHERE Students.Id IN (
	SELECT Students.Id 
	FROM Students
	WHERE Students.FirstName LIKE 'o%'
)
GO
SELECT * FROM Students
GO
SELECT * FROM Students
WHERE EXISTS(
	SELECT * FROM Students 
	WHERE Students.Id = 5
	)


