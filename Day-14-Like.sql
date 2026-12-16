/*
Course          : DBMS Practical
Module          : CO2
Activity        : 14 - Using LIKE
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records using pattern
                  matching and wildcard characters.
*/

USE placement_db;


-- Task 1: Display students whose names
-- begin with the letter A

SELECT * FROM Students
WHERE StudentName LIKE 'A%';


-- Task 2: Display students whose names
-- end with the letter a

SELECT * FROM Students
WHERE StudentName LIKE '%a';


-- Task 3: Display students whose names
-- contain the letter sequence an

SELECT * FROM Students
WHERE StudentName LIKE '%an%';


-- Task 4: Display students whose names
-- have a as the second character

SELECT * FROM Students
WHERE StudentName LIKE '_a%';


-- Task 5: Display training programmes
-- whose names contain the word Java

SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';


-- Task 6: Display students whose names
-- contain exactly five characters

SELECT * FROM Students
WHERE StudentName LIKE '_____';