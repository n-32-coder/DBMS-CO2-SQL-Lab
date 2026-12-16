/*
Course          : DBMS Practical
Module          : CO2
Activity        : 10 - Comparison Operators
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records using comparison
                  operators and WHERE conditions.
*/

USE placement_db;

-- Task 1: Display students whose CGPA is greater than 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;


-- Task 2: Display students whose CGPA is less than 6.0

SELECT * FROM Students
WHERE CGPA < 6.0;


-- Task 3: Display students whose CGPA is equal to 8.5

SELECT * FROM Students
WHERE CGPA = 8.5;


-- Task 4: Display students whose CGPA is not equal to 7.0

SELECT * FROM Students
WHERE CGPA <> 7.0;


-- Task 5: Display students whose CGPA is
-- greater than or equal to 7.0

SELECT * FROM Students
WHERE CGPA >= 7.0;


-- Task 6: Display students whose CGPA is
-- less than or equal to 6.5

SELECT * FROM Students
WHERE CGPA <= 6.5;


-- Task 7: Display training programmes
-- whose fees are greater than 5000

SELECT * FROM TrainingPrograms
WHERE Fee > 5000;


-- Task 8: Display registrations
-- where the score is less than 50

SELECT * FROM Registrations
WHERE Score < 50;