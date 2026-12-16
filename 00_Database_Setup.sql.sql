/*
Course          : DBMS Practical
Module          : CO2
Topic           : College Training and Placement Management
Author          : Nandana Shaji
Register Number : 26PMC139
Date            : 16-12-2026
Purpose         : Create the database and required tables.
*/

-- Create database
CREATE DATABASE IF NOT EXISTS placement_db;

-- Select database
USE placement_db;

-- Verify selected database
SELECT DATABASE();

-- Create Students table

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Semester INT NOT NULL CHECK (Semester > 0),
    CGPA DECIMAL(4,2) CHECK (CGPA BETWEEN 0 AND 10),
    City VARCHAR(50)
) ENGINE=InnoDB;

-- Verify table structure
DESCRIBE Students;

-- Create TrainingPrograms table

CREATE TABLE TrainingPrograms
(
    ProgramID INT PRIMARY KEY AUTO_INCREMENT,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100) NOT NULL,
    Fee DECIMAL(10,2) NOT NULL CHECK (Fee >= 0),
    Duration INT NOT NULL CHECK (Duration > 0)
) ENGINE=InnoDB;

-- Verify table structure
DESCRIBE TrainingPrograms;

-- Create Registrations table

CREATE TABLE Registrations
(
    RegistrationID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    ProgramID INT NOT NULL,
    RegistrationDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Registered',
    Score DECIMAL(5,2) CHECK (Score BETWEEN 0 AND 100),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID),

    CHECK (Status IN
    ('Registered', 'Completed', 'Cancelled'))
) ENGINE=InnoDB;

-- Verify table structure
DESCRIBE Registrations;

-- Create ScholarshipStudents table

CREATE TABLE ScholarshipStudents
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    CGPA DECIMAL(4,2) NOT NULL
        CHECK (CGPA BETWEEN 8.0 AND 10.0),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
) ENGINE=InnoDB;

-- Verify table structure
DESCRIBE ScholarshipStudents;

SHOW TABLES;

DESCRIBE Students;
DESCRIBE TrainingPrograms;
DESCRIBE Registrations;
DESCRIBE ScholarshipStudents;