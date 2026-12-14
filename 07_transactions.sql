-- Transaction examples
-- Run this file after 01_schema_and_sample_data.sql.
USE sql_portfolio;

-- Example transaction: change a student's age.
-- ROLLBACK cancels the change; COMMIT would make it permanent.

START TRANSACTION;

UPDATE students
SET age = age + 1
WHERE student_id = 101;

SELECT student_id, student_name, age
FROM students
WHERE student_id = 101;

ROLLBACK;

-- Confirm that the original age has been restored.
SELECT student_id, student_name, age
FROM students
WHERE student_id = 101;

-- Example COMMIT transaction. This inserts and then permanently
-- retains a demonstration course. Run only once.
START TRANSACTION;

INSERT INTO courses (course_name, credits)
VALUES ('SQL Transaction Demo', 2);

COMMIT;
