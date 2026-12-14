-- Subqueries, CTEs and window functions (MySQL 8.0+)
USE sql_portfolio;

-- 1. Students scoring above the overall average.
SELECT DISTINCT s.student_id, s.student_name
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 2. Students enrolled in Database Management Systems.
SELECT student_id, student_name
FROM students
WHERE student_id IN (
    SELECT e.student_id
    FROM enrollments AS e
    INNER JOIN courses AS c ON e.course_id = c.course_id
    WHERE c.course_name = 'Database Management Systems'
);

-- 3. CTE: calculate each student's average marks.
WITH student_averages AS (
    SELECT student_id, AVG(marks) AS average_marks
    FROM enrollments
    GROUP BY student_id
)
SELECT s.student_name, ROUND(sa.average_marks, 2) AS average_marks
FROM student_averages AS sa
INNER JOIN students AS s
    ON sa.student_id = s.student_id
ORDER BY average_marks DESC;

-- 4. Window function: rank students by average marks.
WITH student_averages AS (
    SELECT student_id, AVG(marks) AS average_marks
    FROM enrollments
    GROUP BY student_id
)
SELECT
    s.student_name,
    ROUND(sa.average_marks, 2) AS average_marks,
    RANK() OVER (ORDER BY sa.average_marks DESC) AS marks_rank
FROM student_averages AS sa
INNER JOIN students AS s
    ON sa.student_id = s.student_id;

-- 5. ROW_NUMBER: rank course marks within each course.
SELECT
    c.course_name,
    s.student_name,
    e.marks,
    ROW_NUMBER() OVER (
        PARTITION BY c.course_id
        ORDER BY e.marks DESC
    ) AS course_rank
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses AS c ON e.course_id = c.course_id;

-- 6. CASE: assign a grade based on marks.
SELECT
    s.student_name,
    c.course_name,
    e.marks,
    CASE
        WHEN e.marks >= 90 THEN 'A+'
        WHEN e.marks >= 80 THEN 'A'
        WHEN e.marks >= 70 THEN 'B'
        WHEN e.marks >= 60 THEN 'C'
        WHEN e.marks >= 40 THEN 'D'
        ELSE 'F'
    END AS grade
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses AS c ON e.course_id = c.course_id;
