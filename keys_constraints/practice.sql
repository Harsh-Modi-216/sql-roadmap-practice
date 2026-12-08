-- Parent table: Departments
CREATE TABLE department_1(
 dept_id    INT PRIMARY KEY,
 dept_name  VARCHAR(50) NOT NULL UNIQUE
 );

-- Child table: Employ

CREATE TABLE EMPLOY(
    emp_id    INT PRIMARY KEY,                  -- PRIMARY KEY----
    emp_name  VARCHAR(100) NOT NULL,            -- NOT NULL (cannot be empty)---
    email     VARCHAR(100) UNIQUE,              -- UNIQUE (no duplicate ---
    salary    DECIMAL(10, 2) CHECK (salary >= 15000), -- CHECK (validates condition)----
    dept_id   INT,
    CONSTRAINT fk_emp_dept
        FOREIGN KEY (dept_id) REFERENCES department_1(dept_id)
        /*
        
        Column-Level Syntax (Shortest — No Constraint Name)
Use this when linking a single column inline:                                                      
    CREATE TABLE employ (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id  INT REFERENCES department_1(dept_id)


Table-Level Syntax (Recommended — With CONSTRAINT Name)
Use this to give the rule an explicit name (fk_employ_dept) so errors are easy to read and the constraint is easy to drop
 or modify later:
    CREATE TABLE employ (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id  INT,
    CONSTRAINT fk_employ_dept FOREIGN KEY (dept_id) REFERENCES department_1(dept_id)



Adding a Foreign Key to an Existing Table (ALTER TABLE)
ALTER TABLE employ
ADD CONSTRAINT fk_employ_dept
FOREIGN KEY (dept_id) REFERENCES department_1(dept_id);
); */
)


------------------------------if u create table and then u want to add key or constraints------------------------
/*   ALTER TABLE employee
   ADD CONSTRAINT pk_emp PRIMARY KEY (emp_id);
 -- Add UNIQUE--------------------------------------------
ALTER TABLE employees
ADD CONSTRAINT uq_emp_email UNIQUE (email);

-- Add CHECK----------------------------
ALTER TABLE employ
ADD CONSTRAINT chk_emp_salary CHECK (salary >= 15000);

-- Add FOREIGN KEY------------------------------------
ALTER TABLE employe
ADD CONSTRAINT fk_emp_dept
FOREIGN KEY (dept_id) REFERENCES departments(dept_id);     */

----------------------------------------------------------------------------------------------------------
INSERT INTO department_1 (dept_id, dept_name) VALUES (1, 'IT'), (2, 'HR');
INSERT INTO employ(emp_id, emp_name, email, salary, dept_id)
VALUES (101, 'Harsh', 'harsh@example.com', 45000, 1);

-- Constraint violations (each fails with an error):
INSERT INTO employ VALUES (101, 'Amit', 'amit@example.com', 30000, 1);   -- Fails: Duplicate PRIMARY KEY (101)
INSERT INTO employ VALUES (102, NULL, 'neha@example.com', 30000, 1);     -- Fails: NOT NULL on emp_name
INSERT INTO employ VALUES (103, 'Neha', 'harsh@example.com', 30000, 1);  -- Fails: Duplicate UNIQUE email
INSERT INTO employ VALUES (104, 'Riya', 'riya@example.com', 10000, 1);   -- Fails: CHECK salary >= 15000
INSERT INTO employ VALUES (105, 'Dev', 'dev@example.com', 30000, 99);

SELECT * FROM department_1;
SELECT * FROM employ;

----------------if u create group of pk--------------
CREATE TABLE course_offerings (

    dept_id   INT,
    course_code VARCHAR(20),
    CREDITS  INT NOT NULL,
    CONSTRAINT pk_course_offerings PRIMARY KEY(dept_id,course_code)
);

-----NOW CHILD TABLE FOR COMPOSITE FOREIGN KEY------

CREATE TABLE ENROLLMENTS (
    student_id  INT,
    dept_id     INT,
    course_code VARCHAR(20),
    grade       CHAR(2),
    CONSTRAINT PK_ENROLLMENTS PRIMARY KEY(student_id,dept_id,course_code),
    CONSTRAINT FK_ENROLLMENTS_OFFERING 
        FOREIGN KEY (dept_id,course_code)
        REFERENCES course_offerings(dept_id,course_code)
)     
