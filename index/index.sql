CREATE TABLE customer
(
 Index_no	        BIGINT NOT NULL,
 Customer_Id	VARCHAR(200)  PRIMARY KEY,
 First_Name	    VARCHAR(100) NOT NULL,
 Last_Name	    VARCHAR(100) NOT NULL,
 Company	    VARCHAR(200)  NULL,
 City	        VARCHAR(100)  NULL,
 Country	    VARCHAR(100)  NULL,
 Phone_1	    VARCHAR(100)  NULL,
 Phone_2	    VARCHAR(100)  NULL,
 Email	        VARCHAR(200)  NULL,
 Subscription_Date	 DATE  NULL,
 Website        VARCHAR(255)   NULL
);

SELECT * FROM customer;

COPY customer(Index_no,Customer_Id,First_Name,Last_Name,Company,City,
               Country,Phone_1,Phone_2,Email,Subscription_Date,Website)
  FROM 'D:\customers-100000.csv'
  DELIMITER ','
  CSV HEADER ;


SELECT Index_no,Customer_Id,First_Name,Last_Name
FROM customer
WHERE  First_Name ='Kaylee' AND Last_Name='Rubio' 


SELECT * FROM customer WHERE Index_no = 10000;


---to see performanse three KEYWORD
--EXPLAIN 
--EXPLAIN ANALYZE
--EXPLAIN FORMATE=JSON

EXPLAIN ANALYZE SELECT * FROM customer WHERE Index_no = 10000;

EXPLAIN  SELECT * FROM customer WHERE Index_no = 10000;

EXPLAIN (FORMAT JSON)  SELECT * FROM customer WHERE Index_no = 10000;

EXPLAIN ANALYZE SELECT * FROM customer WHERE First_Name = 'Kaylee';

CREATE INDEX ix_user_name ON customer(First_Name) --WHERE NAME = 'Kaylee'

show index from customer;

CREATE clustered INDEX ix_product_name on customer(First_Name)

--To create a unique B-tree index on the column title in the table films:
CREATE UNIQUE INDEX title_idx ON customer(Email);


------------------------------ROLLBACK

BEGIN;

UPDATE customer
SET Country = 'InvalidCountry'
WHERE First_Name = 'Kaylee' AND Last_Name = 'Rubio';

-- Verify the temporary change inside this transaction
SELECT Customer_Id, First_Name, Last_Name, Country
FROM customer
WHERE First_Name = 'Kaylee' AND Last_Name = 'Rubio';

-- Undo everything since BEGIN
ROLLBACK;

-- Confirm Country is back to its original value
SELECT Customer_Id, First_Name, Last_Name, Country
FROM customer
WHERE First_Name = 'Kaylee' AND Last_Name = 'Rubio';

----------------------COMMIT

BEGIN;

UPDATE customer
SET Company = 'Verified Mentor Corp'
WHERE Index_no = 10000;

-- Check before committing
SELECT Index_no, First_Name, Company
FROM customer
WHERE Index_no = 10000;

COMMIT;


----------------------SAVEPOINT & ROLLBACK TO


BEGIN;

-- Step 1: Good update
UPDATE customer
SET City = 'Ahmedabad'
WHERE Index_no = 10000;

SAVEPOINT after_city_update;

-- Step 2: Risky/wrong update
DELETE FROM customer
WHERE Index_no = 10000;

-- Undo only Step 2, keeping Step 1
ROLLBACK TO SAVEPOINT after_city_update;

-- Commit Step 1
COMMIT;

-- Verify row still exists with updated City
SELECT Index_no, City, Company
FROM customer
WHERE Index_no = 10000;

--///////////////////////////////////////////////////////////practice

BEGIN;

UPDATE customer
SET Country = 'India'
WHERE Index_no = 10000;

-- Check inside the transaction (shows 'India')
SELECT Index_no, Customer_Id, First_Name, Last_Name, Country
FROM customer
WHERE Index_no = 10000;

ROLLBACK;

-- Confirm it is back to 'China'
SELECT Index_no, Customer_Id, First_Name, Last_Name, Country
FROM customer
WHERE Index_no = 10000;





-----------------------------Commit a Company Rebrand + Audit Log (Index_no = 1)

//*in CSV, Index_no = 1 is
    Jared Jarvis (Custome_ Id = ffeCAb7AbcB0f07,
    Company = Sanchez-Fletcher, Country = Eritrea).*/

CREATE TABLE IF NOT EXISTS customer_audit (
    audit_id     SERIAL PRIMARY KEY,
    Index_no     BIGINT NOT NULL,
    Customer_Id  VARCHAR(200) NOT NULL,
    old_company  VARCHAR(200),
    new_company  VARCHAR(200),
    changed_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

BEGIN;

INSERT INTO customer_audit (Index_no, Customer_Id, old_company, new_company)
SELECT Index_no, Customer_Id, Company, 'Sanchez-Fletcher Holdings'
FROM customer
WHERE Index_no = 1;

UPDATE customer
SET Company = 'Sanchez-Fletcher Holdings'
WHERE Index_no = 1;

COMMIT;

SELECT * FROM customer_audit WHERE Index_no = 1;


--////////SAVEPOINT Demo on Top-Country Rows (Congo / Korea)

BEGIN;

-- Safe update
UPDATE customer
SET City = 'Brazzaville (Verified)'
WHERE Index_no = 1 AND Country = 'Eritrea';

SAVEPOINT sp_after_row_1;

-- Risky bulk update (oops, wrong filter)
UPDATE customer
SET Country = 'Republic of the Congo'
WHERE Country = 'Congo';

-- Undo only the risky bulk update
ROLLBACK TO SAVEPOINT sp_after_row_1;

COMMIT;

--/////// Duplicate Email Catch (imitchell@church.com)
BEGIN;

SELECT Index_no, Customer_Id, First_Name, Last_Name, Email
FROM customer
WHERE Email = 'imitchell@church.com';

-- If you want to test a constraint failure after deduplicating:
DELETE FROM customer WHERE Index_no = 93819;

ROLLBACK; -- Restores Joshua Gallegos

--///////READ ONLY Transaction for Mentor Reporting

BEGIN TRANSACTION READ ONLY;

SELECT Country, COUNT(*) AS customer_count
FROM customer
GROUP BY Country
ORDER BY customer_count DESC
LIMIT 5;

COMMIT;