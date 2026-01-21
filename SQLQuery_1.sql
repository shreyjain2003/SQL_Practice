-- Create database
CREATE DATABASE lpuDB;
GO   -- ends batch 1 (database creation)

-- Switch to database
USE lpuDB;
GO   -- ends batch 2 (context change)

-- Create table: students
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    enrollment_date DATE
);
GO   -- table definition sent as one batch

-- Insert data into students
INSERT INTO students (student_id, first_name, last_name, date_of_birth, enrollment_date) VALUES
(1, 'John', 'Doe', '2000-01-15', '2018-09-01'),
(2, 'Jane', 'Smith', '1999-05-22', '2017-09-01'),
(3, 'Alice', 'Johnson', '2001-03-30', '2019-09-01'),
(4, 'Bob', 'Brown', '2000-12-11', '2018-09-01');
GO

-- Create table: courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);
GO

-- Insert data into courses
INSERT INTO courses (course_id, course_name, credits) VALUES
(101, 'Introduction to Programming', 3),
(102, 'Database Systems', 4),
(103, 'Web Development', 3),
(104, 'Data Structures', 4);
GO

-- Create table: enrollments
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
GO

-- Insert data into enrollments
INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1, 1, 101, '2018-09-05'),
(2, 1, 102, '2018-09-06'),
(3, 2, 101, '2017-09-07'),
(4, 2, 103, '2017-09-08'),
(5, 3, 104, '2019-09-09'),  
(6, 4, 102, '2018-09-10');
GO

-- Query to retrieve all students
SELECT * FROM students;
GO

-- Query to retrieve all courses
SELECT * FROM courses;
GO

-- Query to retrieve all enrollments
SELECT * FROM enrollments;
GO

-- Select students born after 2000-01-01
SELECT * FROM students WHERE date_of_birth > '2000-01-01';
GO

-- Select students with last name starting with J
SELECT * FROM students WHERE last_name LIKE 'J%';
GO

-- Select students enrolled in 2018
SELECT * FROM students WHERE enrollment_date >= '2018-01-01' AND enrollment_date <= '2018-12-31';
GO

-- Get latest 2 enrolled students
SELECT TOP 2 * FROM students ORDER BY enrollment_date DESC;
GO

-- Show all students ordered by date_of_birth (oldest first)
SELECT * FROM students ORDER BY date_of_birth ASC;
GO

--Show distinct enrollment_date
SELECT DISTINCT enrollment_date FROM students;
GO

-- Show top 1 student enrolled most recently
SELECT TOP 1 * FROM students ORDER BY enrollment_date DESC;
GO


SELECT * FROM students;
GO 