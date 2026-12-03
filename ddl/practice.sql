/*create table name of emplyee and  insert  attributes and their values with their datatypes*/ 
	CREATE TABLE employee(
   
   E_id   		   INT,
   E_name 		 VARCHAR(100),
   departmant	 VARCHAR(50),	
   email        VARCHAR(50),
   salary		DECIMAL(10,2)
   
);

INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES(110,'Manoj','Tecqnical','manoj@gmail.com',23000);

INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES (111,'Rajesh','Electric','rajesh@123.com',67000),
				   (112,'Mukesh','Civil','mukesh@123.com',90779);

/* insert values without using attribute name */
INSERT INTO employee
           VALUES (114, 'Karan', 'Technical', 'karan@gmail.com', 48500.50),
                   (115, 'Neha', 'Civil', 'neha@gmail.com', 72000.00);

SELECT * FROM employee;


