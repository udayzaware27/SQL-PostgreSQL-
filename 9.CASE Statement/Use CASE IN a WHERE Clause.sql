DROP TABLE IF EXISTS orders;

CREATE TABLE IF NOT EXISTS orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);


SELECT * FROM orders;

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(101, '2024-11-01', 1500.00),
(102, '2024-11-05', 800.00),
(103, '2024-11-10', 2000.00),
(104, '2024-11-15', 600.00),
(105, '2024-11-20', 3000.00);


-- Use CASE IN a WHERE Clause
SELECT * FROM ORDERS
	WHERE
		CASE
			WHEN TOTAL_AMOUNT > 700 THEN TRUE
			ELSE FALSE
		END;
		


