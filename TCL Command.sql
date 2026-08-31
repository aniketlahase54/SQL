CREATE DATABASE college_db;

USE college_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50),
    city VARCHAR(50),
    marks INT,
    fees DECIMAL(10,2)
);

INSERT INTO students
(student_id, name, course, city, marks, fees)
VALUES
(1, 'Aniket', 'Data Science', 'Pune', 85, 75000),
(2, 'Rahul', 'Python', 'Mumbai', 72, 65000),
(3, 'Amit', 'SQL', 'Nashik', 90, 55000),
(4, 'Sneha', 'Data Science', 'Pune', 88, 75000),
(5, 'Priya', 'Python', 'Nagpur', 67, 65000),
(6, 'Rohit', 'SQL', 'Pune', 76, 55000),
(7, 'Neha', 'Data Science', 'Mumbai', 93, 75000),
(8, 'Akash', 'Python', 'Nashik', 81, 65000),
(9, 'Pooja', 'SQL', 'Pune', 69, 55000),
(10, 'Vishal', 'Data Science', 'Nagpur', 95, 75000);

-- 🔹 COMMIT — Q1–10
-- Start a transaction and increase Aniket's marks by 5. Commit the change.
SELECT @@autocommit;
SET autocommit = 0;

start transaction ;
UPDATE students 
SET 
    marks = marks + 5
WHERE
    student_id = 1;
commit;

set autocommit = 1;

-- Start a transaction and increase Rahul's fees by ₹5,000. Commit the change.
SET autocommit = 0;
start transaction ;
UPDATE students 
SET 
    fees = fees + 5000
WHERE
    student_id = 2;

commit;

set autocommit = 1;

-- Update Amit's city to Pune and permanently save the change using COMMIT.
set autocommit = 0;
start transaction ;
UPDATE students 
SET 
    city = 'Pune'
WHERE
    student_id = 3;

commit;

set autocommit = 1;

-- Update Sneha's marks to 95 and commit the transaction.
set autocommit = 0;
start transaction ;
UPDATE students 
SET 
    marks = 95
WHERE
    student_id = 4;
commit;
set autocommit = 1;

-- Increase the marks of all students by 2 and commit the transaction.
set autocommit = 0;
start transaction ;
update students
set marks = marks + 2;
commit;
set autocommit = 1;

-- Change Priya's course from Python to Data Science and commit.
set autocommit = 0 ;
start transaction;
update students
set course = "Data Science"
where student_id = 5;
commit;
set autocommit = 1;

-- Update Rohit's fees to 60000 and commit.
set autocommit = 0;
start transaction ;
update students
set fees = 60000
where student_id = 6;
commit;
set autocommit = 1;

-- Change Neha's city to Pune and commit.
set autocommit = 0;
start transaction ;
update students
set city = "Pune"
where student_id = 7;
commit;
set autocommit = 1;

-- Update Akash's marks and fees in the same transaction, then commit.
set autocommit = 0;
start transaction;
update students
set marks = 85 , fees = 75000
where student_id = 8 ;
commit;
set autocommit = 1;

-- Insert a new student and permanently save the record using COMMIT.
set autocommit = 0;
start transaction ;
insert into students value (11,"Riya","SQL","Jalgaon",87,30000);
commit;
set autocommit = 1;

-- 🔹 ROLLBACK — Q11–20
-- Increase Aniket's marks by 10, then undo the change using ROLLBACK.
set autocommit = 0;
start transaction;
update students
set marks = marks + 10
where student_id = 1;
rollback;

-- Change Rahul's city to Pune, then rollback the transaction.
update students
set city = "Pune"
where student_id = 2;
rollback;
 
-- Delete Amit's record and undo the deletion using ROLLBACK.
delete from students
where student_id = 3;
rollback;

-- Update all students' marks by +5, then rollback.
update students
set marks = marks + 5;
rollback;

-- Increase Sneha's fees by ₹10,000, then rollback.
update students 
set fees = 40000
where student_id = 4;
rollback;

-- Change Priya's course to SQL, then rollback.
delete from students
where student_id = 5;
rollback;

-- Delete all students from Nagpur, then rollback the transaction.
delete from students
where city = "Nagpur";
rollback;
-- Insert a new student, then use ROLLBACK to remove the inserted record.
insert into students value (11,"Sahil","SQL","Jalgaon",38,76000);
rollback;

-- Perform three different updates and undo all three using one ROLLBACK.
UPDATE students
SET marks = marks + 10
WHERE student_id = 1;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 2;

UPDATE students
SET city = 'Mumbai'
WHERE student_id = 3;

rollback;

set autocommit = 1;

-- 🔹 SAVEPOINT — Q21–35
-- Start a transaction and create a savepoint named sp1.
START TRANSACTION;

SAVEPOINT sp1;

COMMIT;
-- Update Aniket's marks and create a savepoint named sp1.
START TRANSACTION;

UPDATE students
SET marks = 90
WHERE name = 'Aniket';

SAVEPOINT sp1;

COMMIT;

-- Update Rahul's fees after sp1, then rollback to sp1.
START TRANSACTION;

SAVEPOINT sp1;

UPDATE students
SET fees = fees + 5000
WHERE name = 'Rahul';

ROLLBACK TO sp1;

COMMIT;

-- Create two savepoints: sp1 and sp2.
START TRANSACTION;

SAVEPOINT sp1;

SAVEPOINT sp2;

COMMIT;

-- Perform an update after sp1, then rollback to sp1.
START TRANSACTION;

SAVEPOINT sp1;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

ROLLBACK TO sp1;

COMMIT;

-- Insert a new student, create a savepoint, then perform another insert.
START TRANSACTION;

INSERT INTO students
VALUES (11, 'Kiran', 'Python', 'Pune', 80, 65000);

SAVEPOINT sp1;

INSERT INTO students
VALUES (12, 'Snehal', 'SQL', 'Mumbai', 75, 55000);

COMMIT;

-- Rollback to the savepoint and check which records remain.
START TRANSACTION;

INSERT INTO students
VALUES (11, 'Kiran', 'Python', 'Pune', 80, 65000);

SAVEPOINT sp1;

INSERT INTO students
VALUES (12, 'Snehal', 'SQL', 'Mumbai', 75, 55000);

ROLLBACK TO sp1;

SELECT * FROM students;

COMMIT;

-- Create three savepoints: sp1, sp2, and sp3.
START TRANSACTION;

SAVEPOINT sp1;

SAVEPOINT sp2;

SAVEPOINT sp3;

COMMIT;

-- Perform different updates after each savepoint.
START TRANSACTION;

SAVEPOINT sp1;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

SAVEPOINT sp2;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 2;

SAVEPOINT sp3;

UPDATE students
SET city = 'Mumbai'
WHERE student_id = 3;

COMMIT;

-- Rollback to sp2 and observe which changes are undone.
START TRANSACTION;

SAVEPOINT sp1;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

SAVEPOINT sp2;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 2;

SAVEPOINT sp3;

UPDATE students
SET city = 'Mumbai'
WHERE student_id = 3;

ROLLBACK TO sp2;

SELECT * FROM students;

COMMIT;

-- Rollback to sp1 and observe the difference.
START TRANSACTION;

SAVEPOINT sp1;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

SAVEPOINT sp2;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 2;

SAVEPOINT sp3;

UPDATE students
SET city = 'Mumbai'
WHERE student_id = 3;

ROLLBACK TO sp1;

SELECT * FROM students;

COMMIT;

-- Create a savepoint after updating marks, then update fees and rollback only the fees update.
START TRANSACTION;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

SAVEPOINT marks_update;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 1;

ROLLBACK TO marks_update;

COMMIT;

-- Create a savepoint before deleting a record and restore the record using ROLLBACK TO.
START TRANSACTION;

SAVEPOINT before_delete;

DELETE FROM students
WHERE student_id = 5;

ROLLBACK TO before_delete;

SELECT * FROM students
WHERE student_id = 5;

COMMIT;

-- Use SAVEPOINT after every major operation in a transaction.
START TRANSACTION;

INSERT INTO students
VALUES (13, 'Riya', 'Python', 'Pune', 82, 65000);

SAVEPOINT after_insert;

UPDATE students
SET marks = marks + 5
WHERE student_id = 13;

SAVEPOINT after_update;

DELETE FROM students
WHERE student_id = 13;

SAVEPOINT after_delete;

ROLLBACK TO after_update;

COMMIT;

-- Release a savepoint using RELEASE SAVEPOINT.
START TRANSACTION;

UPDATE students
SET marks = marks + 5
WHERE student_id = 1;

SAVEPOINT sp1;

UPDATE students
SET fees = fees + 5000
WHERE student_id = 1;

RELEASE SAVEPOINT sp1;

COMMIT;