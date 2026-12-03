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

-- TRUNCATE (DDL): Badhi rows ek sathe delete kare chhe; WHERE nahi; table rahe.
TRUNCATE TABLE employee;

-- DROP (DDL): Aakhu table j delete kare chhe; pachhi table nathi rehtu.
DROP TABLE employee;




  
WHERE e_id IN (110,111);
