-- allow us to combine result sets from multiple SELECT queries into a single result set
-- UNION
-- UNION ALL

CREATE DATABASE union_demo;


CREATE TABLE headquarters_employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE branch_employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    signup_date DATE,
    status VARCHAR(20)
);


INSERT INTO headquarters_employees VALUES
(101, 'John', 'Smith', 'john.smith@company.com', '2018-03-15', 'IT', 75000.00),
(102, 'Mary', 'Johnson', 'mary.johnson@company.com', '2019-06-22', 'HR', 65000.00),
(103, 'Robert', 'Williams', 'robert.williams@company.com', '2017-11-08', 'Finance', 82000.00),
(104, 'Susan', 'Brown', 'susan.brown@company.com', '2020-01-30', 'Marketing', 68000.00),
(105, 'Michael', 'Davis', 'michael.davis@company.com', '2016-09-12', 'IT', 78000.00);

INSERT INTO branch_employees VALUES
(201, 'James', 'Wilson', 'james.wilson@company.com', '2019-04-18', 'Sales', 62000.00),
(202, 'Patricia', 'Moore', 'patricia.moore@company.com', '2020-07-25', 'Marketing', 59000.00),
(203, 'Linda', 'Taylor', 'linda.taylor@company.com', '2018-08-15', 'HR', 61000.00),
(204, 'Robert', 'Williams', 'robert.williams@company.com', '2017-11-08', 'Finance', 82000.00), 
-- Duplicate
(205, 'Elizabeth', 'Anderson', 'elizabeth.anderson@company.com', '2019-12-03', 'Sales', 64000.00);

INSERT INTO customers VALUES
(1001, 'David', 'Miller', 'david.miller@email.com', '2019-02-14', 'Active'),
(1002, 'Sarah', 'Wilson', 'sarah.wilson@email.com', '2020-05-20', 'Active'),
(1003, 'Michael', 'Davis', 'michael.davis@email.com', '2018-11-30', 'Inactive'), 
 -- Same name as an employee
(1004, 'Jennifer', 'Garcia', 'jennifer.garcia@email.com', '2021-01-05', 'Active'),
(1005, 'Robert', 'Martinez', 'robert.martinez@email.com', '2019-08-22', 'Active');


SELECT * FROM headquarters_employees 
UNION
SELECT * FROM branch_employees ;
/*AFTER applying uper query they not remove duplicate bcs we 
     allow to use emp_id and they had diff id so */

SELECT first_name,last_name,email FROM headquarters_employees 
UNION
SELECT first_name,last_name,email FROM branch_employees ;

/*now u can see in result robert williams show only one time*/

/*if u want  duplicate than run union all */
SELECT first_name,last_name,email FROM headquarters_employees 
UNION ALL
SELECT first_name,last_name,email FROM branch_employees ;

/*
 -------------- UNION --------------

    -- Combines rows from multiple queries into a single result set
    -- Appends rows vertically (stacks them on top of each other)
    -- Requires that all queries have the same number of columns
    -- Column data types must be compatible across all queries
    -- Eliminates duplicate rows by default (use UNION ALL to keep duplicates)


    */
--- Combine employee and customer contact information
SELECT first_name,last_name, email, 'Employee' AS contact_type
FROM headquarters_employees
UNION
SELECT first_name, last_name, email, 'Customer' AS contact_type
FROM customers
ORDER BY contact_type DESC;

--GET ALL EMPLOYEE SORTED BY LAST_NAME
SELECT first_name,last_name,email FROM headquarters_employees 
UNION ALL
SELECT first_name,last_name,email FROM branch_employees
ORDER BY last_name ;


---- Filter Before UNION --
SELECT employee_id,first_name,last_name,department,salary 
FROM headquarters_employees 
WHERE salary > 70000
UNION ALL
SELECT employee_id,first_name,last_name,department,salary
 FROM branch_employees
WHERE salary > 70000
ORDER BY last_name ;


/*jo diff no of column hoy to problem thay pan jo tamare joi e j 6 to bija table ma jya e column ni niche null 
rakhi do ane jo column niche na table ma hoy but upar na hoy to upar ek navu column banavi do*/

SELECT employee_id, first_name, last_name, department, salary, NULL AS status
FROM headquarters_employees
UNION
SELECT customer_id, first_name, last_name, NULL, NULL, status
FROM customers
ORDER BY first_name, last_name;

--- Find ALL Dipartments in headquarters and branch offices
SELECT department 
FROM headquarters_employees
UNION
SELECT department 
FROM branch_employees;

----Find ALL common Dipartments in headquarters and branch offices




