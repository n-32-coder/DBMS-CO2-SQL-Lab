/*
Course          : DBMS Practical
Module          : CO2
Activity        : 7 - Simple SELECT Statements
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve all records and selected
                  columns using SELECT statements.
*/

USE placement_db;


-- Task 1: Display all student records

SELECT * FROM Students;


-- Task 2: Display all training programmes

SELECT * FROM TrainingPrograms;


-- Task 3: Display all registration records

SELECT * FROM Registrations;


-- Task 4: Display StudentName, Department and CGPA

SELECT StudentName, Department, CGPA
FROM Students;


-- Task 5: Display ProgramName and Fee

SELECT ProgramName, Fee
FROM TrainingPrograms;


-- Task 6: Display StudentID, ProgramID and Status

SELECT StudentID, ProgramID, Status
FROM Registrations;


-- Task 7: Display student names and CGPAs
-- using meaningful column aliases

SELECT StudentName AS Student_Name,
       CGPA AS Academic_CGPA
FROM Students;