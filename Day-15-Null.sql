/*
Course          : DBMS Practical
Module          : CO2
Activity        : 15 - Using IS NULL and IS NOT NULL
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Identify missing and available
                  values using NULL conditions.
*/

USE placement_db;


-- Task 1: Display students whose City is NULL

SELECT * FROM Students
WHERE City IS NULL;


-- Task 2: Display students whose City is NOT NULL

SELECT * FROM Students
WHERE City IS NOT NULL;


-- Task 3: Display registrations whose Score is NULL

SELECT * FROM Registrations
WHERE Score IS NULL;


-- Task 4: Display registrations whose Score is NOT NULL

SELECT * FROM Registrations
WHERE Score IS NOT NULL;


-- Task 5: Display students whose CGPA is NULL

SELECT * FROM Students
WHERE CGPA IS NULL;