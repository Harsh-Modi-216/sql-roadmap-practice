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

 SELECT c.customer_id,c.customer_name,o.order_id,o.order_date ,o.total_amount FROM customers 
 AS c LEFT JOIN orders AS o ON  c.customer_id = o.customer_id WHERE o.order_id IS NULL;


 /*SELECT c.customer_id,c.customer_name, COUNT(o.order_id) AS TOTAL_ORDER, 
 IFNULL(SUM(O.total_amount),0 )AS total_spent FROM customers 
 AS c LEFT JOIN orders AS o ON  c.customer_id = o.customer_id 
 GROUP BY  c.customer_id,c.customer_name
 ORDER BY C.customer_id ;*/
-----------------IN pgsql ifnull not use insted of thst use coalesce()-----
  
SELECT c.customer_id,c.customer_name, COUNT(o.order_id) AS TOTAL_ORDER, 
 COALESCE(SUM(O.total_amount),0 )AS total_spent FROM customers 
 AS c LEFT JOIN orders AS o ON  c.customer_id = o.customer_id 
 GROUP BY  c.customer_id,c.customer_name
 ORDER BY C.customer_id ;---------- COALESCE IS USE FOR PUTTING O or anything inplace of NULL-----
 
 
 DROP TABLE IF EXISTS shipping;


-------THIRD TABLE-------
 CREATE TABLE shipping(
    shipping_id INT PRIMARY KEY,
    order_id    INT ,
    shipping_date DATE,
    carrier   VARCHAR(50),
    tracking_number VARCHAR(50),
    FOREIGN KEY(order_id) REFERENCES ORDERS(order_id)
 )
 INSERT INTO shipping (shipping_id,order_id,shipping_date,carrier,tracking_number)
    VALUES
       (1001,101,'2023-01-16','FedEX','FDX123456789'),
       (1002,104,'2023-01-26','UPS','UPS987654321'),
       (1003,105,'2023-02-02','USPS','USPS456789123');
       SELECT * FROM shipping;


 ----qes?
 ----GET CUSTOMERS ,THEIR ORDERS, AND SHIPPING INFORMATION    --

 SELECT
  c.customer_name,
  o.order_id,
  o.order_date,
  o.total_amount,
  s.carrier,
  s.tracking_number

  FROM
        customers C 
  LEFT JOIN 
        orders O ON C.customer_id = O.customer_id
  LEFT JOIN
        shipping S ON O.order_id = S.order_id;

        -----------Analyze NEW York customers and their orders history----


  
 SELECT
  c.customer_name,
  o.order_id,
  o.order_date,
  o.total_amount,
  s.carrier,
  s.tracking_number

  FROM
        customers C 
  LEFT JOIN 
        orders O ON C.customer_id = O.customer_id
  LEFT JOIN
        shipping S ON O.order_id = S.order_id WHERE CITY = 'New York';-------in efficient command bcs where run  after joining------


--------MOST EFFICINT WAY---

  SELECT
  c.customer_name,
  o.order_id,
  o.order_date,
  o.total_amount,
  s.carrier,
  s.tracking_number

  FROM
       (SELECT * FROM customers WHERE CITY = 'New York') C 
  LEFT JOIN 
        orders O ON C.customer_id = O.customer_id
  LEFT JOIN
        shipping S ON O.order_id = S.order_id ;



        /*FIND CUSROMERS WHO haven't ordered in the past 30 days*/
        --have never placed order, OR
        -- Have placed ordes ,but none within the last 30 days

SELECT 
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) as last_order_date
FROM
    customers c 
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY     
      c.customer_id,c.customer_name
HAVING
    MAX(o.order_date) IS NULL
  OR MAX(o.order_date)::date < CURRENT_DATE - INTERVAL '30 days'
  ORDER BY c.customer_id;
  ---/*FOR MYSQL*/last_order_date IS NULL OR last_order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);---