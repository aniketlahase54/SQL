CREATE DATABASE union_db;

USE union_db;

CREATE TABLE students_pune (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50),
    marks INT,
    city VARCHAR(50)
);

CREATE TABLE students_mumbai (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50),
    marks INT,
    city VARCHAR(50)
);

INSERT INTO students_pune
(student_id, student_name, course, marks, city)
VALUES
(1, 'Aniket', 'Data Science', 85, 'Pune'),
(2, 'Rahul', 'Python', 78, 'Pune'),
(3, 'Amit', 'SQL', 90, 'Pune'),
(4, 'Sneha', 'Data Science', 88, 'Pune'),
(5, 'Priya', 'Python', 72, 'Pune'),
(6, 'Rohit', 'SQL', 81, 'Pune'),
(7, 'Neha', 'Data Science', 95, 'Pune'),
(8, 'Akash', 'Python', 69, 'Pune'),
(9, 'Pooja', 'SQL', 87, 'Pune'),
(10, 'Vishal', 'Data Science', 91, 'Pune');

INSERT INTO students_mumbai
(student_id, student_name, course, marks, city)
VALUES
(11, 'Kiran', 'Python', 80, 'Mumbai'),
(12, 'Riya', 'SQL', 76, 'Mumbai'),
(13, 'Sagar', 'Data Science', 89, 'Mumbai'),
(14, 'Komal', 'Python', 74, 'Mumbai'),
(15, 'Nikhil', 'SQL', 83, 'Mumbai'),
(16, 'Pallavi', 'Data Science', 92, 'Mumbai'),
(17, 'Varun', 'Python', 68, 'Mumbai'),
(18, 'Aarti', 'SQL', 79, 'Mumbai'),
(19, 'Aniket', 'Data Science', 85, 'Pune'),
(20, 'Rahul', 'Python', 78, 'Pune');

SELECT * FROM students_pune;

SELECT * FROM students_mumbai;

SELECT student_name, course, marks, city
FROM students_pune

UNION

SELECT student_name, course, marks, city
FROM students_mumbai;


SELECT student_name, course, marks, city
FROM students_pune

UNION ALL

SELECT student_name, course, marks, city
FROM students_mumbai;