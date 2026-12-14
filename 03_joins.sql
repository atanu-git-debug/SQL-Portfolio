-- SQL JOIN practice
USE sql_portfolio;

-- 1. INNER JOIN: students with their department names.
SELECT s.student_id, s.student_name, d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;

-- 2. LEFT JOIN: include students even if they have no department.
SELECT s.student_name, d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;

-- 3. Join three tables: student, enrollment and course.
SELECT s.student_name, c.course_name, e.semester, e.marks
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id
ORDER BY s.student_name, c.course_name;

-- 4. Find students who are not enrolled in any course.
SELECT s.student_id, s.student_name
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 5. CROSS JOIN: every possible student-course combination.
-- This is a demonstration; it can return many rows on large tables.
SELECT s.student_name, c.course_name
FROM students AS s
CROSS JOIN courses AS c;

-- 6. SELF JOIN: pair students in the same department.
SELECT
    s1.student_name AS student_one,
    s2.student_name AS student_two,
    s1.department_id
FROM students AS s1
INNER JOIN students AS s2
    ON s1.department_id = s2.department_id
   AND s1.student_id < s2.student_id;
