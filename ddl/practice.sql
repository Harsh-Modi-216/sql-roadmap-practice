----------------------------------------ALTER TABLE----------------------------------------------
/*----------ADD COLUMN------*/
ALTER TABLE employee
ADD COLUMN E_EXPERIENCE SMALLINT;

SELECT * FROM ENPLOYEES;

INSERT INTO employee (E_EXPERIENCE)
VALUES(4),(8),(10);
/*---------------DROP COLUMN---------------------------*/
ALTER TABLE employee
DROP COLUMN E_EXPERIENCE;

DELETE FROM employee
WHERE E_ID IS NULL;

ALTER TABLE employee
DROP COLUMN IF EXISTS E_WFH;
/*----------------changes column datatype-----------------*/
ALTER TABLE employee
ALTER COLUMN e_id TYPE BIGINT;

/*--------------------------RENAME TABLE-------------------*/
ALTER TABLE IF EXISTS employee
RENAME TO ENPLOYEES;

ALTER TABLE IF EXISTS ENPLOYEES
RENAME TO EMPLOYEE;
/*------------------RENAME column name-------------------*/

ALTER TABLE employee
RENAME COLUMN EMAIL TO E_EMAIL;

SELECT * FROM employee;
/*-----------------------------------------------CREATE TEMP TABLE----------------------*/

CREATE TEMP TABLE MYRESULT(marks INT);
INSERT INTO MYRESULT
 VALUES (89),
        (90),
        (99);
SELECT * FROM MYRESULT;


SELECT salary ,NAME,E_ID,DEPARTMANT,E_EMAIL FROM employee
WHERE SALARY<50000;

/*-----------------------------------------COPY A table--------------------------*/
CREATE TABLE OFFICEEMPLOYEE
AS TABLE EMPLOYEE;

SELECT * FROM OFFICEEMPLOYEE;

CREATE TABLE NEWID           ------COPY WITH NO DATA---------
AS TABLE EMPLOYEE WITH NO DATA;

SELECT * FROM NEWID;

 CREATE TABLE BACKUP         -------COPY WITH CUSTOMIZE DATA--------
 AS SELECT E_ID,NAME,DEPARTMANT,E_EMAIL,salary
 FROM EMPLOYEE
 WHERE SALARY>50000;

 SELECT * FROM BACKUP;
v