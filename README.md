
# DBMS CO2 - SQL Lab

## Student Information

- **Name:** Nandana Shaji
- **Register Number:** 26PMC139
- **Programme:** MCA
- **Academic Year:** 2026-2027
- **Module:** CO2 - DML Commands and Basic SELECT Statements

## Objective

To understand and implement data manipulation,
data retrieval, conditional operators, subqueries
and transaction management using MySQL through
a continuous real-world database scenario.

## Scenario - College Training and Placement Management System

The college maintains a database to manage students
who register for various placement training programmes.

The system is designed to:

- Maintain student information.
- Maintain training programme details.
- Record student registrations.
- Update student and programme information.
- Identify scholarship-eligible students.
- Retrieve information using different conditions.
- Manage transactions using COMMIT and ROLLBACK.
- Prepare reports for placement activities.

## Software Used

- MySQL Community Server 8.4.13
- MySQL Workbench
- Visual Studio Code
- Git
- GitHub
- GitHub CLI
- macOS

## Database Design

**Database Name:** `placement_db`

### Tables Created

| Table | Description |
|---|---|
| Students | Stores student information, department, semester, CGPA and city. |
| TrainingPrograms | Stores programme names, trainers, fees and duration. |
| Registrations | Stores student registrations, programme details, status and scores. |
| ScholarshipStudents | Stores students eligible for scholarship consideration. |

### Relationships

| Relationship | Cardinality |
|---|---|
| Students - Registrations | One-to-Many |
| TrainingPrograms - Registrations | One-to-Many |
| Students - TrainingPrograms | Many-to-Many through Registrations |
| Students - ScholarshipStudents | One-to-Zero-or-One |

### Constraints Implemented

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Uniquely identifies each record. |
| FOREIGN KEY | Maintains relationships between tables. |
| AUTO_INCREMENT | Automatically generates ID values. |
| NOT NULL | Prevents NULL values in mandatory fields. |
| CHECK | Validates CGPA, fees, scores, duration and registration status. |
| DEFAULT | Automatically assigns Registered as the registration status. |

The InnoDB storage engine is used to support
foreign key constraints and transaction management.

## Practical Exercises

| File | Description |
|---|---|
| `00_Database_Setup.sql` | Creates the placement_db database and four required tables. |
| `Day-01-Insert.sql` | Inserts student, training programme and registration records. |
| `Day-02-Update.sql` | Updates student details, programme fees, registration scores and statuses. |
| `Day-03-Delete.sql` | Deletes selected registrations and tests referential integrity. |
| `Day-04-Insert-Subquery.sql` | Inserts scholarship-eligible students using INSERT INTO SELECT and subqueries. |
| `Day-05-Commit.sql` | Demonstrates permanently saving transaction changes using COMMIT. |
| `Day-06-Rollback.sql` | Demonstrates cancelling uncommitted changes using ROLLBACK. |
| `Day-07-Simple-Select.sql` | Retrieves all records, selected columns and column aliases. |
| `Day-08-Arithmetic.sql` | Performs arithmetic calculations on fees, CGPAs and scores. |
| `Day-09-Distinct.sql` | Retrieves unique values and removes duplicate values from query results. |
| `Day-10-Comparison.sql` | Filters records using comparison operators. |
| `Day-11-Between.sql` | Retrieves records within specified ranges using BETWEEN. |
| `Day-12-In.sql` | Filters records using multiple specified values with IN. |
| `Day-13-All.sql` | Compares values with all values returned by a subquery. |
| `Day-14-Like.sql` | Searches records using pattern matching and wildcard characters. |
| `Day-15-Null.sql` | Identifies missing and available values using NULL conditions. |
| `Day-16-And.sql` | Retrieves records satisfying multiple conditions simultaneously. |
| `Day-17-Or.sql` | Retrieves records satisfying at least one condition. |
| `Day-18-Not.sql` | Excludes records using NOT, NOT IN and NOT BETWEEN. |
| `Day-19-Combined-Queries.sql` | Combines logical operators and comparison conditions. |
| `Day-20-Placement-Challenge.sql` | Implements the consolidated placement officer's report using multiple SQL concepts. |

---

## Database Setup

**SQL File:** [00_Database_Setup.sql](./00_Database_Setup.sql)

### Objective

To create a relational database for managing
students, training programmes, registrations
and scholarship information.

### Practical Activities

- Create the placement_db database.
- Create the Students table.
- Create the TrainingPrograms table.
- Create the Registrations table.
- Create the ScholarshipStudents table.
- Implement primary keys and foreign keys.
- Apply appropriate data types and constraints.
- Verify table structures using SHOW TABLES and DESCRIBE.

### Concepts Learned

- CREATE DATABASE
- USE
- CREATE TABLE
- SHOW TABLES
- DESCRIBE
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- CHECK
- DEFAULT

### Learning Outcome

Understood how to design and implement a
relational database using appropriate constraints
and relationships.

---

## Activity 1 - Inserting Records

**SQL File:** [Day-01-Insert.sql](./Day-01-Insert.sql)

### Objective

To insert multiple records into database tables
using INSERT INTO and VALUES.

### Practical Activities

1. Insert 10 student records.
2. Insert 4 training programme records.
3. Insert 12 registration records.
4. Include different departments, cities and CGPAs.
5. Include Registered, Completed and Cancelled statuses.
6. Verify records using SELECT and COUNT.

### Expected Record Count

| Table | Number of Records |
|---|---:|
| Students | 10 |
| TrainingPrograms | 4 |
| Registrations | 12 |

### Concepts Learned

- INSERT INTO
- VALUES
- SELECT
- COUNT
- NULL

### Learning Outcome

Learned how to insert single and multiple
records into relational database tables.

---

## Activity 2 - Updating Existing Records

**SQL File:** [Day-02-Update.sql](./Day-02-Update.sql)

### Objective

To modify existing database records using
UPDATE, SET and WHERE conditions.

### Practical Activities

1. Update the city of a student.
2. Update the CGPA of a student.
3. Increase a selected programme fee by 10%.
4. Change a registration status to Completed.
5. Update scores for a particular programme.
6. Update registration statuses for a programme.

### Concepts Learned

- UPDATE
- SET
- WHERE
- Arithmetic expressions
- Single-record modification
- Multiple-record modification

### Learning Outcome

Learned how to modify existing records using
appropriate conditions without affecting
unrelated records.

---

## Activity 3 - Deleting Records

**SQL File:** [Day-03-Delete.sql](./Day-03-Delete.sql)

### Objective

To remove selected database records and
understand referential integrity constraints.

### Practical Activities

1. Delete a registration using RegistrationID.
2. Delete all cancelled registrations.
3. Delete registrations belonging to a programme.
4. Verify remaining registration records.
5. Attempt to delete a student with existing registrations.

### Expected Result

The number of registration records decreases
from 12 to 8 after the specified deletions.

### Foreign Key Testing

**Expected Error Code:** 1451

MySQL rejects the deletion of a student who
is referenced by existing registration records.

This demonstrates referential integrity.

### Concepts Learned

- DELETE FROM
- WHERE
- FOREIGN KEY
- Referential integrity
- Safe Update Mode

### Learning Outcome

Understood how to remove records safely while
maintaining relationships between database tables.

---

## Activity 4 - Inserting Records Using Subquery

**SQL File:** [Day-04-Insert-Subquery.sql](./Day-04-Insert-Subquery.sql)

### Objective

To insert records into one table by retrieving
eligible records from another table.

### Scholarship Eligibility

Students with a CGPA greater than or equal
to 8.0 are eligible for scholarship consideration.

### Practical Activities

1. Insert eligible students into ScholarshipStudents.
2. Display scholarship-eligible students.
3. Update the CGPA of a student to make the student eligible.
4. Insert newly eligible students using a subquery.
5. Avoid duplicate student records.
6. Verify final scholarship records.

### Expected Result

- Initially eligible students: 5
- Newly eligible students: 1
- Total eligible students: 6

### Concepts Learned

- INSERT INTO SELECT
- Subqueries
- NOT IN
- WHERE
- Conditional insertion

### Learning Outcome

Learned how to transfer selected records between
tables using SQL queries and subqueries.

---

## Activity 5 - Transaction Management Using COMMIT

**SQL File:** [Day-05-Commit.sql](./Day-05-Commit.sql)

### Objective

To permanently save database modifications
using the COMMIT command.

### Practical Activities

1. Display the existing programme fee.
2. Start a transaction.
3. Increase the Java Programming fee by 500.
4. Verify the updated fee.
5. Execute COMMIT.
6. Verify the permanently saved changes.

### Expected Result

| Stage | Fee |
|---|---:|
| Original fee | 6500 |
| Updated fee | 7000 |
| After COMMIT | 7000 |

### Concepts Learned

- START TRANSACTION
- COMMIT
- Transaction management
- Permanent changes

### Learning Outcome

Understood how COMMIT permanently saves
changes made during a database transaction.

---

## Activity 6 - Transaction Management Using ROLLBACK

**SQL File:** [Day-06-Rollback.sql](./Day-06-Rollback.sql)

### Objective

To cancel incorrect database modifications
using the ROLLBACK command.

### Practical Activities

1. Display the original programme fee.
2. Start a transaction.
3. Update the fee to an incorrect amount.
4. Display the modified fee.
5. Execute ROLLBACK.
6. Verify restoration of the original fee.
7. Perform a correct update and execute COMMIT.

### Expected Result

| Stage | Fee |
|---|---:|
| Original fee | 2500 |
| Incorrect update | 15000 |
| After ROLLBACK | 2500 |
| Correct update and COMMIT | 3000 |

### Difference Between COMMIT and ROLLBACK

| COMMIT | ROLLBACK |
|---|---|
| Permanently saves changes | Cancels uncommitted changes |
| Retains updated values | Restores previous values |
| Ends the transaction | Ends the transaction |
| TCL command | TCL command |

### Learning Outcome

Learned how to recover from incorrect
database modifications before committing
a transaction.

---

## Activity 7 - Simple SELECT Statements

**SQL File:** [Day-07-Simple-Select.sql](./Day-07-Simple-Select.sql)

### Objective

To retrieve records and specific columns
from database tables.

### Practical Activities

- Display all student records.
- Display all training programmes.
- Display all registrations.
- Retrieve selected student columns.
- Retrieve programme names and fees.
- Retrieve registration details.
- Display columns using meaningful aliases.

### Concepts Learned

- SELECT
- FROM
- SELECT *
- Column selection
- AS

### Learning Outcome

Learned how to retrieve and present required
information from database tables.

---

## Activity 8 - Arithmetic Operators

**SQL File:** [Day-08-Arithmetic.sql](./Day-08-Arithmetic.sql)

### Objective

To perform arithmetic calculations on
numeric values stored in database tables.

### Practical Activities

1. Add a 500 administrative charge to programme fees.
2. Calculate programme fees after a 10% increase.
3. Calculate programme fees after a 15% discount.
4. Multiply student CGPA by 10 as a practice indicator.
5. Calculate the difference between CGPA and 8.0.
6. Add five bonus marks to registration scores.
7. Calculate remaining fees after deducting an advance.

### Arithmetic Operators

| Operator | Purpose |
|---|---|
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |

### Learning Outcome

Understood how to perform calculations using
SQL without modifying the original stored values.

---

## Activity 9 - Using DISTINCT

**SQL File:** [Day-09-Distinct.sql](./Day-09-Distinct.sql)

### Objective

To retrieve unique values from database tables.

### Practical Activities

- Display distinct departments.
- Display distinct cities.
- Display distinct registration statuses.
- Display distinct semesters.
- Display unique combinations of department and city.
- Display distinct registered programmes.

### Concepts Learned

- DISTINCT
- Duplicate elimination
- Multiple-column selection

### Learning Outcome

Learned how to remove duplicate values from
query results without deleting database records.

---

## Activity 10 - Comparison Operators

**SQL File:** [Day-10-Comparison.sql](./Day-10-Comparison.sql)

### Objective

To filter records using comparison operators
and WHERE conditions.

### Practical Activities

- Retrieve students with CGPA greater than 8.0.
- Retrieve students with CGPA less than 6.0.
- Retrieve students with CGPA equal to 8.5.
- Retrieve students with CGPA not equal to 7.0.
- Retrieve students with CGPA greater than or equal to 7.0.
- Retrieve students with CGPA less than or equal to 6.5.
- Retrieve programmes with fees greater than 5000.
- Retrieve registrations with scores less than 50.

### Comparison Operators

| Operator | Meaning |
|---|---|
| > | Greater than |
| < | Less than |
| = | Equal to |
| <> | Not equal to |
| >= | Greater than or equal to |
| <= | Less than or equal to |

### Learning Outcome

Learned how to retrieve records satisfying
specific numerical and comparison conditions.

---

## Activity 11 - Using BETWEEN

**SQL File:** [Day-11-Between.sql](./Day-11-Between.sql)

### Objective

To retrieve records within specified ranges.

### Practical Activities

- Filter CGPA values between 7.0 and 8.5.
- Filter CGPA values between 6.0 and 7.5.
- Filter programme fees between 3000 and 8000.
- Filter registration scores between 60 and 80.
- Filter students belonging to Semesters 2 to 4.

### Concepts Learned

- BETWEEN
- AND
- Range-based filtering
- Inclusive boundary values

### Learning Outcome

Understood how to retrieve records within
a specified range, including both boundaries.

---

## Activity 12 - Using IN

**SQL File:** [Day-12-In.sql](./Day-12-In.sql)

### Objective

To retrieve records matching any value
from a specified list.

### Practical Activities

- Retrieve students from MCA, MBA and BCA.
- Retrieve students from selected cities.
- Retrieve Registered or Completed registrations.
- Retrieve programmes conducted by selected trainers.
- Retrieve students from Semesters 2, 3 and 4.

### Concepts Learned

- IN
- Multiple-value filtering
- Alternative to multiple OR conditions

### Learning Outcome

Learned how to simplify queries involving
multiple possible values using IN.

---

## Activity 13 - Using ALL with Subquery

**SQL File:** [Day-13-All.sql](./Day-13-All.sql)

### Objective

To compare a value with every value returned
by a subquery.

### Practical Activities

- Retrieve students whose CGPA is greater than
  all CGPAs of BCA students.
- Retrieve registrations whose scores are higher
  than all scores in Python Programming.
- Retrieve programmes whose fees are greater
  than all programme fees of a specified trainer.

### Concepts Learned

- ALL
- Subqueries
- Comparison operators
- Conditional retrieval

### Learning Outcome

Understood how to compare records against
multiple values returned by subqueries.

---

## Activity 14 - Using LIKE

**SQL File:** [Day-14-Like.sql](./Day-14-Like.sql)

### Objective

To retrieve records using partial text
matching and wildcard characters.

### Practical Activities

- Find student names starting with A.
- Find student names ending with a.
- Find names containing the sequence an.
- Find names with a as the second character.
- Find programme names containing Java.
- Find student names containing exactly five characters.

### Wildcard Characters

| Wildcard | Purpose |
|---|---|
| % | Represents zero or more characters |
| _ | Represents exactly one character |

### Learning Outcome

Learned how to search database records
using text patterns and wildcard characters.

---

## Activity 15 - Using IS NULL and IS NOT NULL

**SQL File:** [Day-15-Null.sql](./Day-15-Null.sql)

### Objective

To identify missing and available values
within database records.

### Practical Activities

- Retrieve students whose city is NULL.
- Retrieve students whose city is NOT NULL.
- Retrieve registrations whose score is NULL.
- Retrieve registrations whose score is NOT NULL.
- Retrieve students whose CGPA is NULL.

### Concepts Learned

- NULL
- IS NULL
- IS NOT NULL
- Missing data identification

### Learning Outcome

Understood how to identify and query
missing information in database tables.

---

## Activity 16 - Using AND

**SQL File:** [Day-16-And.sql](./Day-16-And.sql)

### Objective

To retrieve records satisfying multiple
conditions simultaneously.

### Practical Activities

- Retrieve MCA students with CGPA above 7.5.
- Retrieve Semester 2 students with CGPA above 8.0.
- Retrieve Kottayam students with CGPA above 7.0.
- Retrieve completed registrations with scores above 70.

### Learning Outcome

Understood that AND requires all specified
conditions to be satisfied.

---

## Activity 17 - Using OR

**SQL File:** [Day-17-Or.sql](./Day-17-Or.sql)

### Objective

To retrieve records satisfying at least
one of multiple conditions.

### Practical Activities

- Retrieve students belonging to MCA or MBA.
- Retrieve students from Kottayam or Idukki.
- Retrieve students with CGPA above 8.5 or Semester 4.
- Retrieve Registered or Completed registrations.

### Learning Outcome

Understood how OR retrieves records when
at least one specified condition is true.

---

## Activity 18 - Using NOT

**SQL File:** [Day-18-Not.sql](./Day-18-Not.sql)

### Objective

To exclude records based on specified conditions.

### Practical Activities

- Exclude students belonging to MCA.
- Exclude cancelled registrations.
- Retrieve students with CGPA outside 6.0 to 8.0.
- Exclude students from Kottayam and Idukki.
- Retrieve programme fees outside 3000 to 8000.

### Concepts Learned

- NOT
- NOT IN
- NOT BETWEEN
- Condition negation

### Learning Outcome

Learned how to exclude unwanted records
from query results using NOT conditions.

---

## Activity 19 - Combining Logical Operators

**SQL File:** [Day-19-Combined-Queries.sql](./Day-19-Combined-Queries.sql)

### Objective

To retrieve records using multiple logical
and comparison conditions.

### Practical Activities

- Retrieve eligible MCA students from selected semesters.
- Retrieve MCA or MBA students with specified CGPAs.
- Retrieve registrations based on status and score.
- Exclude students from a particular city.
- Combine CGPA ranges with department conditions.

### Operator Precedence

1. Parentheses
2. NOT
3. AND
4. OR

Parentheses are used to group conditions and
ensure the intended evaluation order.

### Learning Outcome

Understood how to combine logical operators
and use parentheses to create accurate queries.

---

## Activity 20 - Consolidated Placement Challenge

**SQL File:** [Day-20-Placement-Challenge.sql](./Day-20-Placement-Challenge.sql)

### Objective

To prepare a placement officer's report by
combining the SQL concepts learned throughout CO2.

### Scenario

The college principal requires a report
identifying students eligible for advanced
placement training.

### Practical Activities

1. Display students belonging to MCA and MBA.
2. Identify students with CGPA above 8.0.
3. Identify students whose CGPA exceeds all BCA students.
4. Display students from selected cities.
5. Identify students using name patterns and CGPA.
6. Filter students using CGPA ranges and city exclusion.
7. Identify completed training registrations with scores above 75.
8. Identify students with missing training scores.
9. Calculate programme fees after a 10% discount.
10. Insert eligible scholarship students using a subquery.
11. Update selected registration statuses.
12. Delete cancelled registrations.
13. Demonstrate transaction management using COMMIT.
14. Demonstrate transaction management using ROLLBACK.

### Concepts Applied

- SELECT and WHERE
- INSERT, UPDATE and DELETE
- Comparison operators
- Arithmetic operators
- BETWEEN and IN
- ALL and subqueries
- LIKE
- IS NULL
- AND, OR and NOT
- INNER JOIN
- COMMIT and ROLLBACK

### Expected Final Database Status

| Table | Number of Records |
|---|---:|
| Students | 10 |
| TrainingPrograms | 4 |
| Registrations | 7 |
| ScholarshipStudents | 6 |

The expected record counts assume that all
activities are executed in the specified order.

### Learning Outcome

Learned how to combine multiple SQL concepts
to solve a real-world database problem and
generate meaningful information for decision-making.

---

## SQL Commands and Concepts Summary

| Category | Commands and Concepts |
|---|---|
| DDL | CREATE DATABASE, CREATE TABLE |
| DML | INSERT, UPDATE, DELETE |
| DQL | SELECT, WHERE, DISTINCT |
| TCL | START TRANSACTION, COMMIT, ROLLBACK |
| Arithmetic Operators | Addition, subtraction, multiplication and division |
| Comparison Operators | Greater than, less than, equal to, not equal to and range comparisons |
| Special Operators | BETWEEN, IN, ALL, LIKE, IS NULL |
| Logical Operators | AND, OR, NOT |
| Subqueries | INSERT INTO SELECT, ALL, NOT IN |
| Relationships | PRIMARY KEY, FOREIGN KEY, INNER JOIN |

## Errors Encountered and Corrected

### Duplicate SQL File Extension

**Problem:** Some SQL files were saved with the
.sql.sql extension.

**Reason:** MySQL Workbench automatically added
the SQL extension while saving the scripts.

**Solution:** Renamed the files to remove the
additional extension before committing them.

### Git Pathspec Error

**Error:** Pathspec did not match any files.

**Reason:** The filename specified in the git add
command did not match the actual saved filename.

**Solution:** Verified filenames using ls,
corrected the file extension and executed
the git add command again.

### Foreign Key Constraint Testing

**Expected MySQL Error:** 1451

An attempt to delete a student referenced by
the Registrations table is expected to fail.

This demonstrates the role of foreign keys
in maintaining referential integrity.

## Execution Evidence

Output screenshots and actual execution
observations will be added after verification.

## GitHub Documentation

Each activity is maintained in a separate
SQL file with meaningful comments explaining
the objective and purpose of the queries.

Git commits are used to maintain a continuous
record of individual practical learning and
progress throughout CO2.

## Overall Learning Outcome

Through this CO2 practical module, I gained an
understanding of relational database management,
data manipulation, data retrieval, arithmetic
operations, conditional filtering, subqueries,
logical operators and transaction management.

The College Training and Placement Management
System demonstrates how SQL can be applied to
manage and retrieve information from a continuous
real-world database scenario.
