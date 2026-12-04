SELECT * FROM employee;

insert into employee
values (117,'MAYANK','HR','mayank@gmail.com',45000),
(118,'Jyoti','HR','Jyok@gmail.com',95000),
(119,'Naman','admin','ama@gmail.com',45089),
(127,'Rajesh','HR','Rajk@gmail.com',89000),
(127,'Ronak','IT','Ronak@gmail.com',34000);

----------------------MIN-------------------

SELECT MIN(SALARY)
FROM employee;

SELECT MIN(SALARY)
FROM employee
WHERE departmant ='IT';

SELECT MIN(SALARY) AS Minsalary_of_hr_department
FROM EMPLOYEE WHERE DEPARTMANT = 'HR';

SELECT MIN(SALARY) AS Minsalary_of_CIVIL_department
FROM EMPLOYEE WHERE DEPARTMANT = 'Civil' AND SALARY > 0;

---------------------------MAX-----------------------
SELECT MAX(SALARY)
FROM employee WHERE DEPARTMANT='HR';

SELECT MIN(SALARY) AS Minsalary_of_IT_department
FROM EMPLOYEE WHERE DEPARTMANT = 'IT';

-------------------------SUM------------------------
SELECT SUM(salary) AS TOTAL_SALARY
FROM employee;

SELECT SUM(SALARY) AS TOTAL_SALARY_HR
FROM EMPLOYEE WHERE DEPARTMANT = 'HR';
--------------------COUNT----------------------------
SELECT COUNT(*)
FROM EMPLOYEE WHERE DEPARTMANT = 'HR';

SELECT COUNT(*)
FROM EMPLOYEE;

SELECT COUNT(DEPARTMANT)
FROM EMPLOYEE;
