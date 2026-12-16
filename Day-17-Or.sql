/*
Course          : DBMS Practical
Module          : CO2
Activity        : 17 - Using OR
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Retrieve records satisfying at least
                  one condition using the OR operator.
*/

USE placement_db;


-- Task 1: Display students belonging to
-- either MCA or MBA department

SELECT * FROM Students
WHERE Department = 'MCA'
OR Department = 'MBA';


-- Task 2: Display students from
-- either Kottayam or Idukki

SELECT * FROM Students
WHERE City = 'Kottayam'
OR City = 'Idukki';


-- Task 3: Display students whose CGPA is
-- greater than 8.5 OR whose semester is 4

SELECT * FROM Students
WHERE CGPA > 8.5
OR Semester = 4;


-- Task 4: Display registrations whose status
-- is either Registered OR Completed

SELECT * FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';