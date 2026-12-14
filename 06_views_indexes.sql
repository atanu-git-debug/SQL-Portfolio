-- Views and indexes
USE sql_portfolio;

-- 1. Create a view showing student results.
CREATE OR REPLACE VIEW student_result_summary AS
SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    COUNT(e.enrollment_id) AS courses_enrolled,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, d.department_name;

-- 2. Query the view.
SELECT *
FROM student_result_summary
ORDER BY average_marks DESC;

-- 3. Add indexes to columns commonly used for searching/joining.
CREATE INDEX idx_students_department
ON students(department_id);

CREATE INDEX idx_enrollments_course
ON enrollments(course_id);

CREATE INDEX idx_enrollments_marks
ON enrollments(marks);

-- 4. Inspect indexes.
SHOW INDEX FROM students;
SHOW INDEX FROM enrollments;

-- 5. Example query to inspect a query plan.
EXPLAIN
SELECT student_id, marks
FROM enrollments
WHERE marks >= 80;
