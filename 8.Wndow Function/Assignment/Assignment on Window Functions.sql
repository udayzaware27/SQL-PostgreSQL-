-- Step 1: Create the table structure in SQL Server
DROP TABLE IF EXISTS employee_sales;

CREATE TABLE employee_sales (
    employee_id VARCHAR(10),
    employee_name VARCHAR(50),
    department VARCHAR(20),
    region VARCHAR(10),
    product VARCHAR(20),
    sales_amount INT,
    units_sold INT,
    sale_date DATE,
    customer_satisfaction INT
);

SELECT * FROM employee_sales;

-- Step 2: 
-- Import data from the CSV file using COPY
COPY employee_sales
FROM '/Library/PostgreSQL/18/imports/employee_sales.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM employee_sales;



--Assignment 1.	Rank Sales by Region
--For each region, assign a rank to each employee based on their sales_amount, from highest to lowest. Use DENSE_RANK().
SELECT EMPLOYEE_ID, EMPLOYEE_NAME, REGION, SALES_AMOUNT,
	DENSE_RANK() OVER(PARTITION BY REGION ORDER BY SALES_AMOUNT DESC) AS SALES_RANK
FROM EMPLOYEE_SALES;


-- Assignment 2. Calculate Running Total of Sales
-- For each department, calculate a running total of sales_amount, ordered by sale_date.
SELECT EMPLOYEE_NAME, DEPARTMENT, SALES_AMOUNT, SALE_DATE,
	SUM(SALES_AMOUNT) OVER(PARTITION BY DEPARTMENT ORDER BY SALE_DATE) AS RUNNING_TOTAL
FROM EMPLOYEE_SALES;


--Assignment 3. Calculate Average Sales Per Employee
--For each employee_id, calculate the average sales_amount.
SELECT EMPLOYEE_ID, EMPLOYEE_NAME,
	AVG(SALES_AMOUNT) OVER(PARTITION BY EMPLOYEE_ID)::NUMERIC(10,2) AS AVERAGE_SALARY
FROM EMPLOYEE_SALES;


--Assignment 4.	Identify Top 5 Employees by Units Sold
SELECT * FROM 
	(SELECT EMPLOYEE_ID, EMPLOYEE_NAME, DEPARTMENT, UNITS_SOLD,
	RANK() OVER(PARTITION BY DEPARTMENT ORDER BY UNITS_SOLD DESC) AS UNIT_SOLD_RANK
FROM EMPLOYEE_SALES) AS RANKED_SALES
WHERE UNIT_SOLD_RANK <= 5;


-- Assignment 5.	Calculate Difference in Sales
-- For each employee, calculate the difference in sales_amount from their previous record.
SELECT EMPLOYEE_ID, EMPLOYEE_NAME, SALE_DATE, SALES_AMOUNT,
	SALES_AMOUNT - LAG(SALES_AMOUNT) OVER(PARTITION BY EMPLOYEE_ID ORDER BY SALE_DATE)
FROM EMPLOYEE_SALES;


-- Assignment 6.	Compute Moving Average of Sales Amount
-- For each region, calculate a 3-record moving average of sales_amount.

SELECT EMPLOYEE_ID, REGION, SALE_DATE, SALES_AMOUNT,
	AVG(SALES_AMOUNT) OVER(PARTITION BY REGION ORDER BY SALE_DATE ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)::DECIMAL(10,2)
	AS MOVING_AVG_SALES
FROM EMPLOYEE_SALES;




