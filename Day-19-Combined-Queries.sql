/*
Course          : DBMS Practical
Module          : CO2
Activity        : 19 - Combining Logical Operators
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records by combining AND,
                  OR, NOT and comparison operators.
*/

USE placement_db;


-- Task 1: Display MCA students whose CGPA is
-- greater than 8.0 AND who are in Semester 2 or 4

SELECT * FROM Students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


-- Task 2: Display students belonging to MCA or MBA
-- AND having a CGPA greater than 7.5

SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;


-- Task 3: Display registrations that are either
-- Completed with a score greater than 70
-- OR Registered with a score greater than 80

SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);


-- Task 4: Display students who are not from
-- Kottayam AND have a CGPA greater than 7.0

SELECT * FROM Students
WHERE NOT (City = 'Kottayam')
AND CGPA > 7.0;


-- Task 5: Display students whose CGPA is between
-- 7.0 and 9.0 AND belong to MCA or MBA

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');