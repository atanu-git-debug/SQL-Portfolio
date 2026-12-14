-- Aggregate functions, GROUP BY and HAVING
USE sql_portfolio;

-- 1. Count the number of students.
SELECT COUNT(*) AS total_students
FROM students;

-- 2. Average, highest and lowest marks.
SELECT
    ROUND(AVG(marks), 2) AS average_marks,
    MAX(marks) AS highest_marks,
    MIN(marks) AS lowest_marks
FROM enrollments;

-- 3. Number of students in each department.
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments AS d
LEFT JOIN students AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY student_count DESC;

-- 4. Average marks in each course.
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
INNER JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 5. Courses with average marks of at least 80.
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
INNER JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) >= 80;

-- 6. Count enrollments per semester.
SELECT semester, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY semester
ORDER BY enrollment_count DESC;
