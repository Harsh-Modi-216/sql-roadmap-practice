SELECT * FROM products;

--1. NOW() -Get CURRRENT Date And Time
SELECT NOW() AS Current_Datetime;


--2. CURRENT_DATE() Get CURRRENT Date 
SELECT Added_date,Current_DATE,(Current_DATE - Added_date) AS Day_diff
FROM products;

-- 3. EXTRACT() – Extract Parts of a Date
-- Extract the year, month, and day from the added_date column.

SELECT product_name,
       EXTRACT(YEAR FROM added_date) AS Year_Added,
       EXTRACT(MONTH FROM added_date) AS MONTH_Added,
       EXTRACT(DAY FROM added_date) AS DAY_Added
FROM products;

-- 4. AGE() – Calculate Age Between Dates
-- Calculate the time difference between added_date and today's date.

SELECT product_name,
       AGE(CURRENT_DATE, added_date) AS Age_since_added
FROM products;


-- 5. TO_CHAR() – Format Dates as Strings
---------------- Format added_date in a custom format (DD-Mon-YYYY)

SELECT product_name,
       TO_CHAR(added_date, 'DD-Mon-YYYY') AS FORMATED_DATE
FROM products;

//////
--Full Month Name and Year (Month DD, YYYY)
SELECT product_name,
       TO_CHAR(added_date, 'Month DD, YYYY') AS full_date
FROM products;

--Day of the Week (Day, DD/MM/YYYY)
SELECT product_name,
       TO_CHAR(added_date, 'FMDay, DD/MM/YYYY') AS day_and_date
FROM products;

--Short Day & Month (Dy, Mon DD)
SELECT product_name,
       TO_CHAR(added_date, 'Dy, Mon DD') AS short_date
FROM products;

--Quarter and Year ("Q"Q-YYYY)
SELECT product_name,
       TO_CHAR(added_date, '"Q"Q-YYYY') AS added_quarter
FROM products;