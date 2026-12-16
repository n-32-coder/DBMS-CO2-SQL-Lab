/*
Course          : DBMS Practical
Module          : CO2
Activity        : 12 - Using IN
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records matching multiple
                  specified values using IN.
*/

USE placement_db;


-- Task 1: Display students belonging to
-- MCA, MBA or BCA departments

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');


-- Task 2: Display students from
-- Kottayam, Idukki or Ernakulam

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- Task 3: Display registrations whose status
-- is either Registered or Completed

SELECT * FROM Registrations
WHERE Status IN ('Registered', 'Completed');


-- Task 4: Display training programmes conducted
-- by either of two specified trainers

SELECT * FROM TrainingPrograms
WHERE Trainer IN ('Arun Joseph', 'Priya Nair');


-- Task 5: Display students belonging to
-- Semester 2, 3 or 4

SELECT * FROM Students
WHERE Semester IN (2, 3, 4);