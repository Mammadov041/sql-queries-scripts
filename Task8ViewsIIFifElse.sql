--VARİABLES, IF, SWITCH
--1. 1-100 diapazonunda olan cüt rəqəmləri ekrana çıxarın
DECLARE @i AS TINYINT = 1
WHILE @i < 100 s
	BEGIN
		IF @i % 2 = 0
			PRINT @i
		SET @i += 1
	END
GO
--2. Authorların sayını Authors adlı dəyişəndə saxlayın, daha sonra bu dəyişəni 5ə vuraraq ekrana çıxarın
USE [Library]
GO
DECLARE @Authors AS INT = 
(
	SELECT COUNT(*)
	FROM Authors
)
PRINT CONCAT('RESULT : ',@Authors * 5)
GO
--3. 5 rəqəmli ədədin polindrom olub olmadığını tapın.
DECLARE @num AS BIGINT = 12121 ,
@reversed_number AS BIGINT = 0 

IF @num > @reversed_number
	SET @reversed_number = (@num % 10) * 10000 + ((@num % 100) / 10) * 1000 + ((@num % 1000) /100) * 100
	 + ((@num % 10000) /1000) * 10  + ((@num % 100000) /10000)
PRINT IIF(@num = @reversed_number,'Polindrom ! ','Not Polindrom !')
GO
--4. İstifadəçinin daxil etdiyi aralıqda (məs 10 və 30) cüt rəqəmlərin cəmini tək rəqəmlərin hasilini hesablayan proqram yazın.
DECLARE @SUM AS INT = 0 , @MULT AS BIGINT = 1 , @i AS TINYINT = 1 , @NUM2 AS TINYINT = 5
WHILE @i < @NUM2
	BEGIN
		IF @i % 2 = 0
			SET	@SUM += @i
		ELSE 
			SET @MULT *= @i
		SET @i += 1
	END
PRINT CONCAT('CUT EDEDLERIN CEMI : ',@SUM)
PRINT CONCAT('TEK EDEDLERIN HASILI : ',@MULT)
GO
--5. Ədədin faktorialını tapan proqram yazın. (Məsələn (! - faktorial işarəsidir), 5! = 1*2*3*4*5)
DECLARE @NUM AS BIGINT = 5 , @FACTORIAL AS BIGINT = 1 
WHILE @NUM > 0
	BEGIN
		SET @FACTORIAL *= @NUM
		SET @NUM -= 1
	END
PRINT CONCAT('FACTORIAL  IS ',@FACTORIAL)
GO
--6. İstifadəçi tam ədəd daxil edir, bu ədədin qalıqsız bölündüyü bütün rəqəmləri ekrana çıxaran proqram yazın.
DECLARE @number AS INT = 46 , @i AS INT = 1 , @count AS INT = 0
WHILE @number >= @i
	BEGIN
		IF @number % @i = 0 
			BEGIN
				SET @count += 1
				PRINT @i 
			END
		SET @i += 1
	END
PRINT CONCAT('COUNT : ',@count)
GO
--7. Ədədin üstünü hesablayan proqram yazın (istifadəçi iki ədəd daxil edəcək əsas və üst
--məs. 2 və 3 cavab 8 alınmalıdır
DECLARE @num AS BIGINT = 7 , @quvvet AS INT = 3 , @num2 AS BIGINT = 0
IF @num2 = 0 
	SET @num2 = @num
WHILE @quvvet > 1 
	BEGIN
		SET @num *= @num2
		SET @quvvet -= 1
	END
PRINT CONCAT('RESULT : ',@num)
GO