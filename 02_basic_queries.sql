-- Basic SQL: SELECT, WHERE, DISTINCT, ORDER BY, LIMIT, INSERT, UPDATE, DELETE
USE sql_portfolio;

-- 1. Display all students.
SELECT * FROM students;

-- 2. Select specific columns.
SELECT student_id, student_name, email
FROM students;

-- 3. Filter students by age.
SELECT student_name, age
FROM students
WHERE age >= 21;

-- 4. Search names using LIKE.
SELECT student_name
FROM students
WHERE student_name LIKE 'A%';

-- 5. Find students admitted between two dates.
SELECT student_name, admission_date
FROM students
WHERE admission_date BETWEEN '2022-01-01' AND '2023-12-31';

-- 6. List unique ages.
SELECT DISTINCT age
FROM students
ORDER BY age;

-- 7. Sort students by name.
SELECT student_id, student_name
FROM students
ORDER BY student_name ASC;

-- 8. Show the three highest marks.
SELECT student_id, marks
FROM enrollments
ORDER BY marks DESC
LIMIT 3;

-- 9. Demonstrate INSERT (uses a separate example ID).
INSERT INTO students
(student_id, student_name, email, age, department_id, admission_date)
VALUES
(108, 'Demo Student', 'demo108@example.com', 21, 1, '2025-08-01');

-- 10. Demonstrate UPDATE, then restore the original value.
UPDATE students
SET age = 22
WHERE student_id = 108;

UPDATE students
SET age = 21
WHERE student_id = 108;

-- 11. Demonstrate DELETE for the demo row.
DELETE FROM students
WHERE student_id = 108;
