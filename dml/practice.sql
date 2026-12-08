/* Core DML Commands*/
/*SELECT
   INSERT
   UPDATE 
   DELETE*/
CREATE TABLE employee(
   
   E_id   		   INT,
   E_name 		 VARCHAR(100),
   departmant	 VARCHAR(50),	
   email        VARCHAR(50),
   salary		DECIMAL(10,2)
   
);
--------------------------------------------------INSERT QUERY---------------------------------------------
INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES(110,'Manoj','Tecqnical','manoj@gmail.com',23000);

INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES (111,'Rajesh','Electric','rajesh@123.com',67000),
				   (112,'Mukesh','Civil','mukesh@123.com',90779);
INSERT INTO employee
           VALUES (114, 'Karan', 'Technical', 'karan@gmail.com', 48500.50),
                   (115, 'Neha', 'Civil', 'neha@gmail.com', 72000.00);

SELECT * FROM employee;
------------------------------------------------/* UPDATE query details*/------------------------------------------

/* update normal syntax*/
UPDATE employee
SET salary = 67000
WHERE E_ID = 110;

/* more than one changes */
UPDATE employee
SET email='nehamehra@gmail.com',
    e_name='Neha Mehra'
WHERE e_id = 115;

/* calculation related changes */
UPDATE employee
SET salary= salary+(salary*0.10)
WHERE departmant = 'Civil';

/*update row more than one(using IN operator)  */
UPDATE employee 
SET salary= 70000
WHERE e_id IN (110,111);  
--------------------------------------------------------DELETE QUERY----------------------------------------------

DELETE FROM employee
WHERE email IS NULL;

DELETE FROM employee
WHERE  e_id IN (110,111);

-- DELETE (DML): Specific rows delete kare chhe; WHERE chale; table rahe.
DELETE FROM employee WHERE E_id = 112;
-------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------07-12-2026-----------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------CREATE TABLE FOR EFFECTIVE QUERY------------------------------------

CREATE TABLE ORDERS (
   order_id INT,
   item VARCHAR(50),
   category VARCHAR(30),
   amount DECIMAL(10,2),
   status VARCHAR(15)
);

INSERT INTO ORDERS   VALUES
         (1, 'Laptop', 'Electronics', 45000.00, 'Completed'),
         (2, 'Mouse', 'Accessories', 800.00, 'Completed'),
         (3, 'Mouse', 'Accessories', 750.00, 'Completed'),
         (4, 'Keyboard', 'Accessories', 1500.00, 'Completed'),
         (5, 'Keyboard', 'Accessories', 1400.00, 'Cancelled'),
         (6, 'Monitor', 'Electronics', 12000.00, 'Completed'),
         (7, 'Headset', 'Accessories', 1200.00, 'Pending'),
         (8, 'Mouse', 'Accessories', 900.00, 'Cancelled'),
         (9, 'Laptop', 'Electronics', 48000.00, 'Completed');

SELECT * FROM ORDERS;

SELECT COUNT(order_id),category
FROM ORDERS 
GROUP BY category;

SELECT COUNT(order_id),category
FROM ORDERS 
WHERE STATUS ='Completed'/*apply condition*/
GROUP BY category;

SELECT
 item, 
 COUNT(amount) AS TOTAL_ITEM,
 SUM(amount) AS TOTAL_SALARY
 FROM orders
 GROUP BY item;

-------------------------------having clause-------------------------

 SELECT category, SUM(amount)
 FROM orders
 WHERE amount>1000
GROUP BY category
HAVING SUM(amount)>10000;

SELECT STATUS, COUNT(STATUS)
FROM ORDERS
WHERE AMOUNT <=1500
GROUP BY STATUS
HAVING COUNT(STATUS) <= 2;

SELECT * FROM ORDERS
ORDER BY amount ASC;

 ------------------task--------------------
 /*1
 Task 1 (SUM + HAVING):
Calculate the total amount for each category, and return only categories where the total amount is greater than 20000.00*/
SELECT category, SUM(amount) AS TOTAL_AMOUNT
FROM orders 
GROUP BY category
HAVING SUM(amount) > 20000;
/*2
Task 2 (COUNT + HAVING):
Count how many orders exist for each item, and return only items ordered more than once (also display the order count and
 total amount for each).*/

 SELECT item,COUNT(order_id) AS order_count,
             sum(amount) AS TOTAL_AMOUNT
 FROM ORDERS
 GROUP BY item
 HAVING COUNT(order_id)>1;

 /*3
 Task 3 (AVG + HAVING):
Find the average amount (AVG(amount)) for each status (Completed, Pending, Cancelled), and return only statuses where the
 average amount is greater than 1000.00.*/
 SELECT 
 STATUS , 
COUNT(order_id) AS order_count,
ROUND(AVG(AMOUNT) ,2)AS avg_amount
 FROM ORDERS
 GROUP BY STATUS
 HAVING AVG(AMOUNT)>1000.00;

 /*4
 Task 4 (WHERE + GROUP BY + HAVING):
Filter for 'Completed' orders only (WHERE), group them by category, and return only categories whose completed 
orders have a total amount greater than 5000.00.*/
SELECT
category, 
COUNT(order_id) AS completed_count,
SUM(AMOUNT)
FROM ORDERS
WHERE STATUS = 'Completed'
GROUP BY category
HAVING SUM(AMOUNT) > 5000;

/*5
Task 5 (Multi-Column GROUP BY + HAVING):
Group the rows by both category and status, count the orders for each pair, and return only pairs that have
 at least 2 orders (greater than or equal to 2).*/

 SELECT category,status,
       COUNT(ORDER_ID) AS order_count
       FROM orders
       GROUP BY category,STATUS
       HAVING COUNT(ORDER_ID) >= 2;
       
/*6
Task 6 (MIN / MAX + GROUP BY + HAVING):
Group orders by category and show only categories where the maximum single amount (MAX(amount)) is
 greater than 10000.00 (also display MIN(amount) and MAX(amount)).*/

 SELECT category,
       MAX(AMOUNT),
       MIN(AMOUNT)
      FROM orders
      GROUP BY category
      HAVING MAX(AMOUNT)>10000;
/*7
Task 7 (HAVING with COUNT and SUM):
Group by item and return only items that have at least 2 orders (COUNT(order_id) >= 2)
 and a total amount (SUM(amount)) greater than 2500.00.*/

SELECT item,COUNT(ORDER_ID),SUM(AMOUNT) AS TOTAL_AMOUNT
       FROM orders
      
       GROUP BY item 
       HAVING COUNT(ORDER_ID)>=2 AND  SUM(AMOUNT) >2500;

/*8
Task 8 (WHERE ... IN (...) + GROUP BY + HAVING):
Consider only 'Completed' and 'Pending' orders (WHERE status IN ('Completed', 'Pending')), 
group by category, and return only categories with more than 1 matching order (COUNT(order_id) > 1).*/  

SELECT category,count(order_id) AS order
FROM orders
WHERE status IN ( 'Completed','Pending')
GROUP BY category
HAVING count(order_id)>1;







