USE [Library]
GO
--11. Student və Teacherlər arasında ən məşhur mövzunu(ları) çıxarın.
--11. To deduce the most popular subjects (and) among students and teachers.
SELECT T.[Name] , COUNT(T.[Name])
FROM Books AS B INNER JOIN S_Cards AS SC
ON B.Id = SC.Id_Book
INNER JOIN T_Cards AS TC
ON B.Id = TC.Id_Book
INNER JOIN Themes AS T
ON B.Id_Themes = T.Id
GROUP BY T.[Name]
HAVING COUNT(T.[Name]) = (
	SELECT TOP 1 COUNT(T2.[Name])
	FROM Books AS B2 INNER JOIN S_Cards AS SC2
	ON B2.Id = SC2.Id_Book
	INNER JOIN T_Cards AS TC2
	ON B2.Id = TC2.Id_Book
	INNER JOIN Themes AS T2
	ON B2.Id_Themes = T2.Id
	GROUP BY T2.[Name] 
	ORDER BY COUNT(T2.[Name]) DESC
)
GO
--12. Kitabxanaya neçə tələbə və neçə müəllim gəldiyini ekrana çıxarın.
--12. Display the number of teachers and students who visited the library.
SELECT (SELECT SUM(CountCards) 
FROM (
    SELECT COUNT(SC.Id) AS CountCards
    FROM S_Cards AS SC
    INNER JOIN Students AS S ON SC.Id_Student = S.Id
    GROUP BY SC.Id_Student
) AS Counts) AS [Student count who visited library],(
SELECT SUM(CountCards2)
FROM (
    SELECT COUNT(TC.Id) AS CountCards2
    FROM T_Cards AS TC
    INNER JOIN Teachers AS T ON TC.Id_Teacher = T.Id
    GROUP BY TC.Id_Teacher
) AS Counts)AS [Teacher count who visited library]
GO
--13. If you count the total number of books in the library for 100%, then you need to calculate how many books (in percentage terms) each faculty took.
--13. Əgər bütün kitabların sayını 100% qəbul etsək, siz hər fakultənin neçə faiz kitab götürdüyünü hesablamalısınız.
SELECT * FROM Faculties
SELECT * FROM Groups
SELECT * FROM Students


SELECT F.[Name] AS [Faculty Name] ,(COUNT(SC.Id_Book) * 100)  / (
	SELECT SUM(CountBooks)
	FROM (
    SELECT COUNT(SC.Id_Book) AS CountBooks
    FROM S_Cards AS SC
    INNER JOIN Students AS S ON SC.Id_Student = S.Id
    GROUP BY SC.Id_Book
	)AS Counts) AS [all Book count taken by faculties (IN PERCENT '%')]
FROM Groups AS G INNER JOIN Students AS S
ON G.Id = S.Id_Group
INNER JOIN Faculties AS F
ON G.Id_Faculty = F.Id
INNER JOIN S_Cards AS SC
ON SC.Id_Student = S.Id
INNER JOIN Books AS B
ON SC.Id_Book = B.Id
GROUP BY F.[Name]
GO

SELECT (SELECT SUM(CountBooks) 
FROM (
    SELECT COUNT(SC.Id_Book) AS CountBooks
    FROM S_Cards AS SC
    INNER JOIN Students AS S ON SC.Id_Student = S.Id
    GROUP BY SC.Id_Book
) AS Counts) AS [all Book count taken by faculties]

--14, Ən çox oxuyan fakultə cə dekanatlığı ekrana çıxarın
--14. Display the most reading faculty and the most reading department.
SELECT COUNT(F.Id) AS [Count] , F.[Name] AS [Name of department & faculty]
FROM Students AS S INNER JOIN Groups AS G
ON S.Id_Group = G.Id
INNER JOIN Faculties AS F
ON F.Id = G.Id_Faculty
GROUP BY F.[Name]
HAVING (COUNT(F.Id) = (
	SELECT TOP 1 COUNT(F2.Id)
	FROM Students AS S2 INNER JOIN Groups AS G2
	ON S2.Id_Group = G2.Id
	INNER JOIN Faculties AS F2
	ON F2.Id = G2.Id_Faculty
	GROUP BY F2.[Name]
	ORDER BY COUNT(F2.Id) DESC
	)
)
UNION
SELECT COUNT(D.Id) AS [Count] , D.[Name] 
FROM Teachers AS T INNER JOIN Departments AS D
ON T.Id_Dep = D.Id
GROUP BY D.[Name]
HAVING (COUNT(D.Id) = (
	SELECT TOP 1 COUNT(D2.Id)
	FROM Teachers AS T2 INNER JOIN Departments AS D2
	ON T2.Id_Dep = D2.Id
	GROUP BY D2.[Name]
	ORDER BY COUNT(D2.Id) DESC
	)
)
GO
--15. Show the author (s) of the most popular books among teachers and students.
--15. Tələbələr və müəllimlər arasında ən məşhur authoru çıxarın.
SELECT A.FirstName + ' ' + A.LastName AS [Most popular author among teachers and students]
FROM Books AS B INNER JOIN Authors AS A
ON A.Id = B.Id_Author
INNER JOIN S_Cards AS SC
ON SC.Id_Book = B.Id
GROUP BY B.Id,A.FirstName,A.LastName
HAVING COUNT(B.Id) = (
	SELECT TOP 1 COUNT(B2.Id) 
	FROM Books AS B2 INNER JOIN Authors AS A2
	ON A2.Id = B2.Id_Author
	INNER JOIN S_Cards AS SC2
	ON SC2.Id_Book = B2.Id
	GROUP BY B2.Id
	ORDER BY COUNT(B2.Id) DESC
)
UNION 
SELECT A.FirstName + ' ' + A.LastName
FROM Books AS B INNER JOIN Authors AS A
ON A.Id = B.Id_Author
INNER JOIN T_Cards AS TC
ON TC.Id_Book = B.Id
GROUP BY B.Id,A.FirstName,A.LastName
HAVING COUNT(B.Id) = (
	SELECT TOP 1 COUNT(B2.Id) 
	FROM Books AS B2 INNER JOIN Authors AS A2
	ON A2.Id = B2.Id_Author
	INNER JOIN T_Cards AS TC2
	ON TC2.Id_Book = B2.Id
	GROUP BY B2.Id
	ORDER BY COUNT(B2.Id) DESC
)


GO
--16. Display the names of the most popular books among teachers and students.
--16. Müəllim və Tələbələr arasında ən məşhur kitabların adlarını çıxarın.
SELECT B.[Name] AS [Most popular books among teachers and students]
FROM Books AS B INNER JOIN S_Cards AS SC
ON SC.Id_Book = B.Id
GROUP BY B.[Name]
HAVING COUNT(B.Id) = (
	SELECT TOP 1 COUNT(B2.Id) 
	FROM Books AS B2 INNER JOIN S_Cards AS SC2
	ON SC2.Id_Book = B2.Id
	GROUP BY B2.Id
	ORDER BY COUNT(B2.Id) DESC
)
UNION 
SELECT B.[Name] AS [Most popular books among teachers and students]
FROM Books AS B INNER JOIN T_Cards AS TC
ON TC.Id_Book = B.Id
GROUP BY B.[Name]
HAVING COUNT(B.Id) = (
	SELECT TOP 1 COUNT(B2.Id) 
	FROM Books AS B2 INNER JOIN T_Cards AS TC2
	ON TC2.Id_Book = B2.Id
	GROUP BY B2.Id
	ORDER BY COUNT(B2.Id) DESC
)
GO
--17. Show all students and teachers of designers.
--17. Dizayn sahəsində olan bütün tələbə və müəllimləri ekrana çıxarın.
SELECT T.FirstName + T.LastName AS [Full name of teachers or students who has 'Design' faculty or department] 
FROM Teachers AS T INNER JOIN Departments AS D
ON T.Id_Dep = D.Id
WHERE D.[Name] LIKE '%Design%'
UNION
SELECT S.FirstName + S.LastName
FROM Students AS S INNER JOIN Groups AS G
ON S.Id_Group = G.Id
INNER JOIN Faculties AS F 
ON F.Id = G.Id_Faculty
WHERE F.[Name] LIKE '%Design%'
GO
--18. Show all information about students and teachers who have taken books.
--18. Kitab götürən tələbə və müəllimlər haqqında informasiya çıxarın.
SELECT S.Id AS [Student and Teacher ID who have taken books] , S.FirstName + ' ' + S.LastName AS [Student & Teacher Fullname]
FROM Books AS B INNER JOIN S_Cards AS SC
ON B.Id = SC.Id_Book
INNER JOIN T_Cards AS TC
ON B.Id = TC.Id_Book
INNER JOIN Students AS S
ON SC.Id_Student = S.Id
GROUP BY S.Id,S.FirstName,S.LastName
UNION
SELECT T.Id  , T.FirstName + ' ' + T.LastName 
FROM Books AS B INNER JOIN T_Cards AS TC
ON B.Id = TC.Id_Book
INNER JOIN Teachers AS T
ON TC.Id_Teacher = T.Id
GROUP BY T.Id,T.FirstName,T.LastName
GO
--19. Show books that were taken by both teachers and students.
--19. Müəllim və şagirdlərin cəmi neçə kitab götürdüyünü ekrana çıxarın.
SELECT B.[Name] AS [hem muellim hemde sagirdler terefinden goturulen kitablar :]
FROM Books AS B
INNER JOIN S_Cards AS SC 
ON SC.Id_Book = B.Id 
INNER JOIN T_Cards AS TC
ON B.Id = TC.Id_Book
GROUP BY B.[Name]
GO
--20. Show how many books each librarian issued.
--20. Hər kitbxanaçının (libs) neçə kitab verdiyini ekrana çıxarın
SELECT L.FirstName + ' ' + L.LastName + '- gived to students' AS [Librarian fullname] , COUNT(L.Id) AS [Count of books taken by students & teachers]
FROM S_Cards AS SC INNER JOIN Libs AS L
ON SC.Id_Lib = L.Id
GROUP BY L.Id , L.FirstName , L.LastName
UNION
SELECT L.FirstName + ' ' + L.LastName + '- gived to teachers' , COUNT(L.Id) 
FROM T_Cards AS TC INNER JOIN Libs AS L
ON TC.Id_Lib = L.Id
GROUP BY L.Id , L.FirstName , L.LastName 
GO

