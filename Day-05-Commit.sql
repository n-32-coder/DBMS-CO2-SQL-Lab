/*
Course          : DBMS Practical
Module          : CO2
Activity        : 5 - Transaction Management using COMMIT
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Understand how COMMIT permanently
                  saves database changes.
*/

USE placement_db;

-- Task 1: Display existing programme fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;


-- Task 2: Start transaction and increase fee by 500

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 202;


-- Task 3: Verify updated fee before COMMIT

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;


-- Task 4: Permanently save the transaction

COMMIT;


-- Task 5: Verify permanently saved changes

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 202;

-- Expected final fee: 7000.00