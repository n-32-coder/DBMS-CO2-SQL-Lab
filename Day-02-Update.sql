/*
Course          : DBMS Practical
Module          : CO2
Activity        : 2 - Updating Existing Records
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Modify existing database records
                  using UPDATE, SET and WHERE.
*/

USE placement_db;

-- Task 1: Change student city

UPDATE Students
SET City = 'Idukki'
WHERE StudentID = 103;

-- Verify updated record
SELECT * FROM Students
WHERE StudentID = 103;

-- Task 2: Update student CGPA

UPDATE Students
SET CGPA = 7.90
WHERE StudentID = 108;

-- Verify updated record
SELECT * FROM Students
WHERE StudentID = 108;

-- Task 3: Increase programme fee by 10%

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

-- Verify updated fee
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

-- Task 4: Change registration status

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 303
AND Status = 'Registered';

-- Verify updated registration
SELECT * FROM Registrations
WHERE RegistrationID = 303;

-- Task 5: Update scores for a training programme

UPDATE Registrations
SET Score = 85
WHERE ProgramID = 201;

-- Verify updated scores
SELECT * FROM Registrations
WHERE ProgramID = 201;

-- Task 6: Update all registration statuses
-- for Python Programming

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 201;

-- Verify updated statuses
SELECT * FROM Registrations
WHERE ProgramID = 201;

-- Display all updated student records
SELECT * FROM Students;

-- Display all updated programmes
SELECT * FROM TrainingPrograms;

-- Display all updated registrations
SELECT * FROM Registrations;