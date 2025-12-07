-- single line comment 
/* 
MULTI 
LINE
COMMENT 
*/

--  D D L  COMMANDS -----> (CREATE , DROP , TRUNCATE)
--  D M L  COMMANDS -----> (SELECT , UPDATE , INSERT , DELETE)
--  PRINT 


USE [master]
CREATE DATABASE Saed_DB
DROP DATABASE Saed_DB
-- -- -- -- -- -- -- -- -- -- -- -- -- --
USE Saed_DB
CREATE TABLE Students
(
	Id bigint,
	[Name] nvarchar(50),
	Gender bit ,
	BirthDate date


)