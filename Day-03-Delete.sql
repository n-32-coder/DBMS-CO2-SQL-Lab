/*
Course          : DBMS Practical
Module          : CO2
Activity        : 3 - Deleting Records
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Delete selected records and understand
                  referential integrity constraints.
*/

USE placement_db;

-- Display existing records
SELECT * FROM Registrations;

-- Task 1: Delete a single registration

-- Verify the record before deletion
SELECT * FROM Registrations
WHERE RegistrationID = 308;

-- Delete the selected registration
DELETE FROM Registrations
WHERE RegistrationID = 308;

-- Verify deletion
SELECT * FROM Registrations
WHERE RegistrationID = 308;


-- Task 2: Delete cancelled registrations

-- Display cancelled registrations
SELECT * FROM Registrations
WHERE Status = 'Cancelled';

-- Delete cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify deletion
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- Task 3: Delete registrations for a programme

-- Verify registrations before deletion
SELECT * FROM Registrations
WHERE ProgramID = 204;

-- Delete registrations
DELETE FROM Registrations
WHERE ProgramID = 204;

-- Verify deletion
SELECT * FROM Registrations
WHERE ProgramID = 204;

-- Task 4: Verify remaining registrations

SELECT * FROM Registrations;

-- Count remaining registrations
SELECT COUNT(*) AS TotalRegistrations
FROM Registrations;

-- Task 5: Test referential integrity

-- Verify the student
SELECT * FROM Students
WHERE StudentID = 101;

-- Verify associated registrations
SELECT * FROM Registrations
WHERE StudentID = 101;

-- Verify foreign key definition
SHOW CREATE TABLE Registrations;

-- Verify foreign key checks
SELECT @@FOREIGN_KEY_CHECKS;

-- Expected Error 1451:
-- Cannot delete a parent record referenced
-- by a foreign key in another table.

DELETE FROM Students
WHERE StudentID = 101;

SELECT * FROM Students
WHERE StudentID = 101;

