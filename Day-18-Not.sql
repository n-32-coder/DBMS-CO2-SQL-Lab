/*
Course          : DBMS Practical
Module          : CO2
Activity        : 18 - Using NOT
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Exclude specific records using
                  the NOT logical operator.
*/

USE placement_db;


-- Task 1: Display all students who do not
-- belong to the MCA department

SELECT * FROM Students
WHERE NOT (Department = 'MCA');


-- Task 2: Display registrations whose status
-- is not Cancelled

SELECT * FROM Registrations
WHERE NOT (Status = 'Cancelled');


-- Task 3: Display students whose CGPA
-- is not between 6.0 and 8.0

SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;


-- Task 4: Display students who are
-- not from Kottayam or Idukki

SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');


-- Task 5: Display training programmes whose fees
-- are not between 3000 and 8000

SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;