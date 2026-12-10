/*----------------------------------------------
  --------------------left join-----------------
------------------------------------------------*/
--LEFT JOIN (LEFT OUTER JOIN)
-- It returns ALL records from the left table and only the matching records from the right table.
-- If no match exists in the right table, NULL values will be returned for the right table's columns.

CREATE DATABASE left_join_tutorial;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, customer_name, email, city)
VALUES
    (1, 'John Smith', 'john@example.com', 'New York'),
    (2, 'Jane Doe', 'jane@example.com', 'Los Angeles'),
    (3, 'Robert Johnson', 'robert@example.com', 'Chicago'),
    (4, 'Emily Davis', 'emily@example.com', 'Houston'),
    (5, 'Michael Brown', 'michael@example.com', 'Phoenix');

INSERT INTO orders (order_id, customer_id, order_date, total_amount)
VALUES
    (101, 1, '2023-01-15', 150.75),
    (102, 3, '2023-01-16', 89.50),
    (103, 1, '2023-01-20', 45.25),
    (104, 2, '2023-01-25', 210.30),
    (105, 3, '2023-02-01', 75.00);
    SELECT * FROM customers;
     SELECT * FROM orders;

 /*all customers and all orders associat with them means all 
 customers have to prsent if they dont have their orders then null*/

 SELECT c.customer_name,c.customer_id,o.order_id,o.order_date,o.total_amount FROM customers c
 LEFT JOIN ORDERS o ON c.customer_id = o.customer_id;

SELECT
  c.customer_id,
  c.customer_name,
  COUNT(o.order_id) AS order_count,
  COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-----Joining Customers, Orders, and Shipping---
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  city VARCHAR(50)
);



CREATE TABLE shipping (
  shipping_id SERIAL PRIMARY KEY,
  order_id INT REFERENCES orders(order_id),
  shipping_date DATE,
  carrier VARCHAR(50),
  tracking_number VARCHAR(100)
);


SELECT
  c.customer_id,
  c.customer_name,
  o.order_id,
  o.order_date,
  o.total_amount,
  s.shipping_date,
  s.carrier,
  s.tracking_number
FROM customers AS c
LEFT JOIN orders AS o
  ON c.customer_id = o.customer_id
LEFT JOIN shipping AS s
  ON o.order_id = s.order_id;


--------LEFT JOIN With Alias s----------
