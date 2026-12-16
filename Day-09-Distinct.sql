/*
Course          : DBMS Practical
Module          : CO2
Activity        : 9 - Using DISTINCT
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve unique values from
                  database tables using DISTINCT.
*/

USE placement_db;


-- Task 1: Display different departments

SELECT DISTINCT Department
FROM Students;


-- Task 2: Display different cities

SELECT DISTINCT City
FROM Students;


-- Task 3: Display different registration statuses

SELECT DISTINCT Status
FROM Registrations;


-- Task 4: Display different semesters

SELECT DISTINCT Semester
FROM Students;


-- Task 5: Display unique combinations
-- of Department and City

SELECT DISTINCT Department, City
FROM Students;


-- Task 6: Display different training programmes
-- for which students have registered

SELECT DISTINCT ProgramID
FROM Registrations;