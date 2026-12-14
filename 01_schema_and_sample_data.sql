-- SQL Portfolio: Student Database
-- Dialect: MySQL 8.0+
-- Run this file first.

CREATE DATABASE IF NOT EXISTS sql_portfolio;
USE sql_portfolio;

DROP VIEW IF EXISTS student_result_summary;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    age TINYINT UNSIGNED,
    department_id INT,
    admission_date DATE NOT NULL,
    CONSTRAINT chk_student_age CHECK (age BETWEEN 16 AND 60),
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits TINYINT UNSIGNED NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    marks DECIMAL(5,2),
    enrollment_date DATE NOT NULL,
    CONSTRAINT chk_marks CHECK (marks BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course_semester
        UNIQUE (student_id, course_id, semester)
);

INSERT INTO departments (department_name) VALUES
('Computer Science'), ('Information Technology'),
('Electronics'), ('Mechanical');

INSERT INTO students
(student_id, student_name, email, age, department_id, admission_date)
VALUES
(101, 'Ayan Giri', 'ayan101@example.com', 21, 1, '2023-08-01'),
(102, 'Riya Sen', 'riya102@example.com', 21, 1, '2023-08-01'),
(103, 'Arjun Das', 'arjun103@example.com', 22, 2, '2022-08-01'),
(104, 'Neha Roy', 'neha104@example.com', 20, 3, '2024-08-01'),
(105, 'Rahul Paul', 'rahul105@example.com', 22, 1, '2022-08-01'),
(106, 'Mita Dey', 'mita106@example.com', 21, 4, '2023-08-01'),
(107, 'Sourav Pal', 'sourav107@example.com', 20, 2, '2024-08-01');

INSERT INTO courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Java Programming', 4),
('Computer Networks', 3),
('Operating Systems', 4),
('Software Engineering', 3);

INSERT INTO enrollments
(student_id, course_id, semester, marks, enrollment_date)
VALUES
(101, 1, 'Semester 5', 92, '2025-01-10'),
(101, 2, 'Semester 5', 88, '2025-01-10'),
(101, 3, 'Semester 5', 81, '2025-01-10'),
(102, 1, 'Semester 5', 85, '2025-01-10'),
(102, 2, 'Semester 5', 91, '2025-01-10'),
(103, 1, 'Semester 5', 78, '2025-01-10'),
(103, 4, 'Semester 5', 82, '2025-01-10'),
(104, 3, 'Semester 3', 89, '2025-01-10'),
(105, 1, 'Semester 7', 95, '2025-01-10'),
(105, 5, 'Semester 7', 87, '2025-01-10'),
(106, 2, 'Semester 5', 73, '2025-01-10'),
(107, 4, 'Semester 3', 68, '2025-01-10');
