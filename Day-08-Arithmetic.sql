/*
Course          : DBMS Practical
Module          : CO2
Activity        : 8 - Arithmetic Operators
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Perform calculations on database
                  records using arithmetic operators.
*/

USE placement_db;


-- Task 1: Display programme fee with an additional
-- administrative charge of 500

SELECT ProgramName, Fee,
       Fee + 500 AS RevisedFee
FROM TrainingPrograms;


-- Task 2: Display programme fee after a 10% increase

SELECT ProgramName, Fee,
       Fee * 1.10 AS IncreasedFee
FROM TrainingPrograms;


-- Task 3: Display programme fee after a 15% discount

SELECT ProgramName, Fee,
       Fee * 0.85 AS DiscountedFee
FROM TrainingPrograms;


-- Task 4: Display CGPA multiplied by 10
-- as a percentage-equivalent indicator

SELECT StudentName, CGPA,
       CGPA * 10 AS PercentageIndicator
FROM Students;


-- Task 5: Display the difference between CGPA and 8.0

SELECT StudentName, CGPA,
       CGPA - 8.0 AS CGPADifference
FROM Students;


-- Task 6: Display registration scores
-- with 5 additional bonus marks

SELECT RegistrationID, StudentID, Score,
       Score + 5 AS BonusScore
FROM Registrations;


-- Task 7: Display remaining programme fee
-- after deducting an advance payment of 1000

SELECT ProgramName, Fee,
       Fee - 1000 AS RemainingFee
FROM TrainingPrograms;