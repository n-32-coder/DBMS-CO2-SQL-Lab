/*
Course          : DBMS Practical
Module          : CO2
Activity        : 4 - Inserting Records Using Subquery
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Insert scholarship-eligible students
                  using INSERT INTO SELECT.
*/

USE placement_db;

-- Verify existing records
SELECT * FROM Students;

SELECT * FROM ScholarshipStudents;

-- Task 1: Insert scholarship-eligible students

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- Task 2: Display scholarship-eligible students

SELECT * FROM ScholarshipStudents;

-- Task 3: Update CGPA to make a student eligible

-- Display existing CGPA
SELECT * FROM Students
WHERE StudentID = 108;

-- Update CGPA
UPDATE Students
SET CGPA = 8.30
WHERE StudentID = 108;

-- Verify updated record
SELECT * FROM Students
WHERE StudentID = 108;

-- Task 4: Insert newly eligible students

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

-- Task 5: Verify scholarship records

SELECT * FROM ScholarshipStudents
ORDER BY StudentID;

-- Count total scholarship students
SELECT COUNT(*) AS TotalScholarshipStudents
FROM ScholarshipStudents;