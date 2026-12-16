/*
Course          : DBMS Practical
Module          : CO2
Activity        : 6 - Transaction Management using ROLLBACK
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Understand how ROLLBACK cancels
                  uncommitted database changes.
*/

USE placement_db;


-- Task 1: Display existing programme fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;


-- Task 2: Start transaction and update incorrect fee

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 15000
WHERE ProgramID = 203;


-- Task 3: Display incorrectly updated fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;


-- Task 4: Cancel the incorrect update

ROLLBACK;


-- Task 5: Verify that the original fee is restored

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;


-- Task 6: Perform another update and execute COMMIT

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 203;

-- Verify updated fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

-- Permanently save the correct update

COMMIT;

-- Final verification

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 203;

-- Expected final fee: 3000.00