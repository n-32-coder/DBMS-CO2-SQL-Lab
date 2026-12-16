/*
Course          : DBMS Practical
Module          : CO2
Activity        : 1 - Inserting Records
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Insert student, training programme
                  and registration records.
*/

USE placement_db;

SHOW TABLES;
-- Insert 10 student records

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Arun', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Anjali', 'Female', 'MCA', 4, 9.10, 'Idukki'),
(103, 'Rahul', 'Male', 'BCA', 3, 7.00, 'Ernakulam'),
(104, 'Meera', 'Female', 'MBA', 2, 8.20, 'Kottayam'),
(105, 'Nandana', 'Female', 'MCA', 2, 9.20, 'Idukki'),
(106, 'Kiran', 'Male', 'BCA', 4, 5.80, 'Thrissur'),
(107, 'Diya', 'Female', 'MBA', 3, 6.50, 'Ernakulam'),
(108, 'Akhil', 'Male', 'BCom', 2, 7.80, 'Alappuzha'),
(109, 'Sneha', 'Female', 'BCA', 4, 8.00, NULL),
(110, 'Rohan', 'Male', 'MCA', 3, 7.50, 'Kottayam');

-- Verify inserted records
SELECT * FROM Students;

-- Insert 4 training programmes

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'Arun Joseph', 5000.00, 40),
(202, 'Java Programming', 'Priya Nair', 6500.00, 50),
(203, 'Aptitude Training', 'Manoj Kumar', 2500.00, 20),
(204, 'Data Science', 'Arun Joseph', 9000.00, 60);

-- Verify inserted records
SELECT * FROM TrainingPrograms;

-- Insert 12 registration records

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID,
 RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-12-01', 'Completed', 85),
(302, 102, 202, '2026-12-01', 'Completed', 92),
(303, 103, 201, '2026-12-02', 'Registered', NULL),
(304, 104, 203, '2026-12-02', 'Completed', 78),
(305, 105, 204, '2026-12-03', 'Registered', NULL),
(306, 106, 202, '2026-12-03', 'Completed', 45),
(307, 107, 203, '2026-12-04', 'Cancelled', NULL),
(308, 108, 201, '2026-12-04', 'Registered', NULL),
(309, 109, 202, '2026-12-05', 'Completed', 72),
(310, 110, 204, '2026-12-05', 'Cancelled', NULL),
(311, 101, 203, '2026-12-06', 'Registered', NULL),
(312, 105, 201, '2026-12-06', 'Completed', 95);

-- Verify inserted records
SELECT * FROM Registrations;

-- Count student records
SELECT COUNT(*) AS TotalStudents
FROM Students;

-- Count training programmes
SELECT COUNT(*) AS TotalPrograms
FROM TrainingPrograms;

-- Count registrations
SELECT COUNT(*) AS TotalRegistrations
FROM Registrations;