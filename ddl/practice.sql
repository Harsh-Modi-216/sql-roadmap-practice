CREATE TABLE employee(
   
   E_id   		   INT,
   E_name 		 VARCHAR(100),
   departmant	 VARCHAR(50),	
   email        VARCHAR(50),
   salary		DECIMAL(10,2)
   
);
DROP TABLE employee1;
INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES(110,'Manoj','Tecqnical','manoj@gmail.com',23000);

INSERT INTO employee(E_id,E_name,departmant,email,salary)
			VALUES (111,'Rajesh','Electric','rajesh@123.com',67000),
				   (112,'Mukesh','Civil','mukesh@123.com',90779);
