/*
Course          : DBMS Practical
Module          : CO2
Activity        : 11 - Using BETWEEN
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records within specified
                  ranges using the BETWEEN operator.
*/

USE placement_db;


-- Task 1: Display students whose CGPA
-- is between 7.0 and 8.5

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;


-- Task 2: Display students whose CGPA
-- is between 6.0 and 7.5

SELECT * FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;


-- Task 3: Display training programmes whose fees
-- are between 3000 and 8000

SELECT * FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;


-- Task 4: Display registrations with scores
-- between 60 and 80

SELECT * FROM Registrations
WHERE Score BETWEEN 60 AND 80;


-- Task 5: Display students whose semester
-- is between 2 and 4

SELECT * FROM Students
WHERE Semester BETWEEN 2 AND 4;