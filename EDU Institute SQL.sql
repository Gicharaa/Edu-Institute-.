-- SQL PRACTICAL ASSIGNMENT

-- 1. DATABASE CREATION AND TABLE SETUP
CREATE DATABASE edu_institute;
USE edu_institute;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender CHAR(1),
    enrollment_date DATE,
    program VARCHAR(50)
);

-- 2. DATA INSERTION
INSERT INTO students (student_id, name, age, gender, enrollment_date, program) VALUES
(1, 'Alice Kimani', 22, 'F', '2023-09-01', 'Data Science'),
(2, 'Brian Otieno', 24, 'M', '2022-01-15', 'Business Administration'),
(3, 'Caroline Mwangi', 20, 'F', '2023-06-10', 'Computer Science'),
(4, 'David Njoroge', 23, 'M', '2021-07-05', 'Information Technology'),
(5, 'Evelyn Wambui', 21, 'F', '2023-08-25', 'Cyber Security');

-- 3. BASIC QUERIES
SELECT * FROM students WHERE program = 'Data Science';
SELECT COUNT(*) AS 'Total Students' FROM students;

-- 4. FUNCTION USAGE
SELECT CURRENT_DATE() AS "Today's Date";
SELECT UPPER(name) AS 'Name', enrollment_date FROM students;

-- 5. ADVANCED QUERIES
SELECT program, COUNT(*) AS 'Number of Students'
FROM students
GROUP BY program
ORDER BY COUNT(*) DESC;

SELECT name, age
FROM students
WHERE age = (SELECT MIN(age) FROM students);
