DROP TABLE IF EXISTS orders2;

CREATE TABLE IF NOT EXISTS orders2 (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

SELECT * FROM orders2;

INSERT INTO orders2 (customer_id, order_date, total_amount) VALUES
(101, '2024-11-01', 1500.00),
(102, '2024-11-05', 800.00),
(103, '2024-11-10', 2000.00),
(104, '2024-11-15', 600.00),
(105, '2024-11-20', 3000.00);


-- Use values instead of condition
-- Adding new column
ALTER TABLE ORDERS2 ADD COLUMN REGION VARCHAR(10);

UPDATE ORDERS2
SET REGION = CASE
				WHEN CUSTOMER_ID=101 THEN 'North'
				WHEN CUSTOMER_ID=101 THEN 'East'
				WHEN CUSTOMER_ID=101 THEN 'West'
				WHEN CUSTOMER_ID=101 THEN 'North'
				ELSE 'South'
			END;
			
SELECT * FROM orders2;



-- Total amount with TAX - North = 0.18 , south = 0.12, East = 0.05, West = 0
SELECT order_id, customer_id, order_date, total_amount, region,
	total_amount + CASE
						WHEN REGION='North' THEN total_amount*0.18
						WHEN REGION='South' THEN total_amount*0.12
						WHEN REGION='East' THEN total_amount*0.05
						ELSE 0
					END ::decimal(10,2) AS Total_amount_with_TAX		
FROM ORDERS2;

