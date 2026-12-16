/*
Course          : DBMS Practical
Module          : CO2
Activity        : 20 - Placement Officer's Report
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Combine SQL queries, data manipulation,
                  subqueries and transaction management.
*/

USE placement_db;


-- Task 1: Display all students belonging to MCA and MBA

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');


-- Task 2: Identify students with CGPA above 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;


-- Task 3: Identify students whose CGPA is higher
-- than every student in the BCA department

SELECT * FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
    AND CGPA IS NOT NULL
);


-- Task 4: Display students from
-- Kottayam, Idukki and Ernakulam

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- Task 5: Display students whose names start with A
-- and whose CGPA is above 7.0

SELECT * FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


-- Task 6: Display students whose CGPA is between
-- 7.0 and 9.0, excluding students from Kottayam

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


-- Task 7: Identify students who have completed
-- their training and obtained scores above 75

SELECT Students.StudentID,
       Students.StudentName,
       Registrations.ProgramID,
       Registrations.Score,
       Registrations.Status
FROM Students
INNER JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Status = 'Completed'
AND Registrations.Score > 75;


-- Task 8: Identify students who have not yet
-- received their training scores

SELECT DISTINCT Students.StudentID,
       Students.StudentName
FROM Students
INNER JOIN Registrations
ON Students.StudentID = Registrations.StudentID
WHERE Registrations.Score IS NULL;


-- Task 9: Calculate programme fee
-- after applying a 10% discount

SELECT ProgramName, Fee,
       Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;


-- Task 10: Insert eligible students into
-- ScholarshipStudents using a subquery
-- Avoid duplicate scholarship records

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN
(
    SELECT StudentID
    FROM ScholarshipStudents
);

-- Verify scholarship records

SELECT * FROM ScholarshipStudents;


-- Task 11: Update the status of a selected registration

UPDATE Registrations
SET Status = 'Cancelled'
WHERE RegistrationID = 311
AND Status = 'Registered';

-- Verify updated status

SELECT * FROM Registrations
WHERE RegistrationID = 311;


-- Task 12: Delete cancelled registrations

-- Display cancelled registrations before deletion

SELECT * FROM Registrations
WHERE Status = 'Cancelled';

-- Temporarily disable Safe Update Mode

SET @PreviousSafeUpdates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Restore the previous Safe Update Mode setting

SET SQL_SAFE_UPDATES = @PreviousSafeUpdates;

-- Verify deletion

SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- Task 13: Demonstrate a transaction using COMMIT

-- Display existing fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;

-- Start transaction

START TRANSACTION;

-- Increase Java Programming fee by 500

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 202;

-- Verify updated fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;

-- Permanently save changes

COMMIT;

-- Verify committed changes

SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;


-- Task 14: Demonstrate a transaction using ROLLBACK

-- Display existing fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 203;

-- Start transaction

START TRANSACTION;

-- Incorrectly update the Aptitude Training fee

UPDATE TrainingPrograms
SET Fee = 15000
WHERE ProgramID = 203;

-- Display incorrectly updated fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 203;

-- Cancel the incorrect update

ROLLBACK;

-- Verify that the original fee is restored

SELECT * FROM TrainingPrograms
WHERE ProgramID = 203;


-- Final verification

SELECT * FROM Students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;

SELECT * FROM ScholarshipStudents;

-- End of CO2 Placement Challenge