-- 🔵 DDL — Data Definition Language
-- 1. Create a database named college_db.
CREATE DATABASE college_db;
USE college_db;

-- 2. Create a table named students with columns:
-- student_id, name, age, city, course, marks.
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    dept VARCHAR(50),
    marks INT
);

-- 3. Add a gender column to the students table.

alter table students add column gender varchar(10);

-- 4. Add an email column with datatype VARCHAR(100).
alter table students add column email varchar(100);

-- 5. Modify the name column to VARCHAR(100).
alter table students modify column name varchar(100);

-- 6. Modify the marks column to DECIMAL(5,2).
alter table students modify column marks decimal(5,2);

-- 7. Rename the students table to student_details.
rename table students to student_details;

-- 8. Rename the column city to location.
alter table student_details rename column city to location;

-- 9. Remove the email column from the table.
alter table student_details drop column email;

-- 10. Create a table named courses with:
-- course_id, course_name, duration.
CREATE TABLE courses (
    course_id INT,
    course_name VARCHAR(50),
    duration INT
);

-- 11. Add a primary key to course_id.
alter table courses modify column course_id int primary key;

-- 12. Add a NOT NULL constraint to course_name.
alter table courses modify column course_name varchar(50) not null;

-- 13. Create a teachers table with appropriate constraints.
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    subject VARCHAR(50) NOT NULL
);

-- 14. Create a copy of the students table structure without copying the data.
CREATE TABLE students_copy
LIKE student_details;

-- 15. Delete the teachers table permanently.
drop table teachers;

-- 16. Remove all records from students using a DDL command.
TRUNCATE TABLE student_details;

-- 17. Delete the college_db database.
drop database college_db;

-- 🟢 DML — Data Manipulation Language
-- 18. Insert one student record into the students table.
insert into students (student_id,name,age,city,dept,marks) 
value (1,"Vaibhav",21,"jalgaon","MECH",76);

-- 19. Insert five student records using separate INSERT statements.
insert into students (student_id,name,age,city,dept,marks) 
value (2,"Om",22,"jalgaon","MECH",46);

insert into students (student_id,name,age,city,dept,marks) 
value (3,"Kartik",21,"jalgaon","COMP",76);

insert into students (student_id,name,age,city,dept,marks) 
value (4,"Prathamesh",21,"Raver","COMP",54);

insert into students (student_id,name,age,city,dept,marks) 
value (5,"Rahul",23,"Bhuswal","COMP",66);

insert into students (student_id,name,age,city,dept,marks) 
value (6,"Aakash",31,"jalgaon","MECH",56);

-- 20. Insert multiple students using a single INSERT statement.
insert into students values(7,"Sahil",21,"pune","ECE",67),
(8,"aadity",22,"Muktainagar","COMP",76),
(9,"mayur",23,"Jalagoan","EEE",65),
(10,"sandip",24,"Mumbai","IT",78);

insert into students value
(12,"Rohit",24,"Dehli","IT",38);

-- 21. Insert a student whose name is Aniket, age is 22, city is Pune, and marks are 85.
insert into students value(11,"Aniket",22,"Pune","COMP",85);

-- 22. Update the marks of student ID 1 to 90.
update students
set marks = 90
where student_id = 1;

-- 23. Increase the marks of all students by 5.
UPDATE students
SET marks = marks + 5
WHERE student_id > 0;

-- 24. Increase marks by 10 for students whose marks are below 50.
update students
set marks = marks + 10
where marks < 50 and student_id > 0;

-- 25. Change the city of student ID 3 to Mumbai.
update students 
set city = "Mumbai"
where student_id = 3;

-- 27. Update the age of students from 22 to 23.
update students 
set age = age+1
where age = 22 and student_id > 0;

-- 28. Update the marks of students from Pune by adding 10.
update students 
set marks = marks + 10
where city = "pune" and student_id > 0;

-- 29. Delete the student whose student_id is 5.
delete from students
where student_id = 5;

-- 30. Delete all students whose marks are below 35.
delete from students
where marks < 35 and student_id > 0;

-- 31. Delete students who belong to the Mumbai city.
delete from students
where city = "Mumbai" and student_id > 0;

-- 32. Delete students whose age is greater than 25.
delete from students 
where age > 25 and student_id > 0;

-- 33. Delete all records from the students table.
DELETE FROM students
WHERE student_id > 0;

-- 🟡 DQL — Data Query Language
-- DQL mainly uses SELECT to retrieve data.
-- 36. Display all records from the students table.
SELECT 
    *
FROM
    students;

-- 37. Display only name, city, and marks.
SELECT 
    name, city, marks
FROM
    students;

-- 38. Display students whose marks are greater than 80.
SELECT 
    *
FROM
    students
WHERE
    marks > 80;

-- 39. Display students whose marks are between 60 and 80.
SELECT 
    *
FROM
    students
WHERE
    marks BETWEEN 60 AND 80;

-- 40. Display students who belong to Pune.
SELECT 
    *
FROM
    students
WHERE
    city = 'pune';

-- 41. Display students who are not from Mumbai.
SELECT 
    *
FROM
    students
WHERE
    city != 'Mumbai';

-- 42. Display students whose age is greater than or equal to 18.
SELECT 
    *
FROM
    students
WHERE
    age >= 18;
    
-- 43. Display students enrolled in either COMP or ECE.
SELECT 
    *
FROM
    students
WHERE
    dept = 'COMP' OR dept = 'ECE';

-- 44. Display students whose name starts with A.
SELECT 
    *
FROM
    students
WHERE
    name LIKE 'A%';
    
-- 45. Display students whose name ends with h.
SELECT 
    *
FROM
    students
WHERE
    name LIKE '%h';

-- 47. Display all unique cities from the students table.
SELECT DISTINCT
    city
FROM
    students;
    
-- 48. Display students ordered by marks in descending order.
SELECT 
    *
FROM
    students
ORDER BY marks DESC;

-- 49. Display the top 5 students based on marks.
SELECT 
    *
FROM
    students
ORDER BY marks DESC
LIMIT 5;

-- 50. Display students whose marks are greater than 70 and 
-- who belong to Pune, sorted by marks from highest to lowest.
SELECT 
    *
FROM
    students
WHERE
    marks > 70 AND city = 'pune'
ORDER BY marks DESC