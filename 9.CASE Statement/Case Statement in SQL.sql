DROP TABLE IF EXISTS employees;

CREATE TABLE IF NOT EXISTS employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    salary NUMERIC(10, 2),
    department VARCHAR(50),
    gender VARCHAR(10)
);

SELECT * FROM employees;

INSERT INTO employees (name, salary, department, gender) VALUES
('Aditi', 90000.00, 'Finance', 'Female'),
('Santosh', 75000.00, 'IT', 'Male'),
('Vikas', 48000.00, 'HR', 'Male'),
('Vinita', 50000.00, 'Finance', 'Female'),
('Arti', 30000.00, 'IT', 'Female');

-- Categorize Emp Salaries
SELECT emp_id, name, salary,
	CASE
		WHEN salary > 80000 THEN 'High Salary'
		WHEN salary BETWEEN 50000 AND 80000 THEN 'Medium Salary'
		ELSE 'Low Salary'
	END AS Salary_Category
FROM employees;



-- CASE statements with aggrigation
SELECT DEPARTMENT,
	COUNT(
		CASE
			WHEN GENDER='Male' THEN 1
		END 
	) AS MALE_COUNT,

	COUNT(
		CASE
			WHEN GENDER='Female' THEN 1 
		END 
	) AS FEMALE_COUNT
	
FROM EMPLOYEES
GROUP BY DEPARTMENT;
