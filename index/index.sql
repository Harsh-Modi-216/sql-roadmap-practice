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




