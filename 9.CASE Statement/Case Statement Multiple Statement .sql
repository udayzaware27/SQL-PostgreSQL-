-- Case Statment

DROP TABLE IF EXISTS students;

CREATE TABLE IF NOT EXISTS students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    marks INTEGER
);

SELECT * FROM students;

INSERT INTO students (name, marks) VALUES
('Vijay', 85),
('Rahul', 45),
('Anita', 65),
('Sujay', 30),
('Srilekha', 75);


-- Example 3: Determine Grade as well as Pass/Fail Status
SELECT STUDENT_ID, NAME, MARKS,
	CASE
		WHEN MARKS >= 90 THEN 'A++'
		WHEN MARKS >= 80 THEN 'A+'
		WHEN MARKS >= 70 THEN 'A'
		WHEN MARKS >= 50 THEN 'B+'
		WHEN MARKS >= 35 THEN 'C'
		ELSE 'Fail'
	END
FROM STUDENTS;