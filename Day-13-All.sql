/*
Course          : DBMS Practical
Module          : CO2
Activity        : 13 - Using ALL with Subquery
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Compare values with all the values
                  returned by a subquery.
*/

USE placement_db;


-- Task 1: Display students whose CGPA is greater
-- than ALL the CGPAs of students in BCA department

SELECT * FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- Task 2: Display registrations whose score is
-- greater than ALL scores in Python Programming

SELECT * FROM Registrations
WHERE Score > ALL
(
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 201
    AND Score IS NOT NULL
);


-- Task 3: Display training programmes whose fees
-- are greater than ALL fees of programmes
-- conducted by Priya Nair

SELECT * FROM TrainingPrograms
WHERE Fee > ALL
(
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'Priya Nair'
);