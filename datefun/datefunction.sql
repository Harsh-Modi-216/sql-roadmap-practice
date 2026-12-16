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

--/////////////////////practice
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
--/////////////////////

-- 6. DATE_PART() - Get Specific Date Part
-- Extract the day of the week from added_date.

SELECT product_name,added_date,
       DATE_PART('dow',added_date) as day_of_week
FROM products;

SELECT product_name,added_date,
       DATE_PART('year',added_date) as day_of_week
FROM products;

SELECT product_name,added_date,
       DATE_PART('month',added_date) as day_of_week
FROM products;



-- 7. DATE_TRUNC() - Truncate Date to Precision
-- Truncate added date to the start of the month.
SELECT product_name,
       DATE_TRUNC('week', added_date) AS week_start
FROM products;       

SELECT product_name,
       DATE_TRUNC('month', added_date) AS Month_start
FROM products;  

SELECT product_name,
       DATE_TRUNC('week', added_date) AS week_start,
       DATE_PART('isodow', added_date) AS day_of_week
FROM products;  


-- 8. INTERVAL - Add or Subtract Time Intervals
-- Add 6 months to the added_date.

SELECT product_name, added_date,
       added_date + INTERVAL '6 days' AS new_date
FROM products;

SELECT product_name, added_date,
       added_date + INTERVAL '6 months' AS new_date,
       (added_date + INTERVAL '6 months' )::date -added_date AS gap 
FROM products;

-- 9. CURRENT_TIME() - Get Current Time
-- Retrieve only the current time.

SELECT CURRENT_TIME AS current_time;
-- 10. TO_DATE() - Convert String to Date
-- Convert a string to a date format.

SELECT TO_DATE('28-11-2024', 'DD-MM-YYYY') AS converted_date;

--///////////////////////////////////////////

--///////////////PRACTICE///////////////////

--///////////////////////////////////////////
-- 1. Extract the day of the week (0 = Sunday to 6 = Saturday) from added_date
SELECT product_name, added_date,
       DATE_PART('dow', added_date) AS day_of_week
FROM products;

-- 2. Extract the ISO day of the week (1 = Monday to 7 = Sunday) from added_date
SELECT product_name, added_date,
       DATE_PART('isodow', added_date) AS iso_day_of_week
FROM products;

-- 3. Extract the quarter (1 to 4) from added_date
SELECT product_name, added_date,
       DATE_PART('quarter', added_date) AS quarter_num
FROM products;

-- 4. Extract the day of the year (1 to 366) from added_date
SELECT product_name, added_date,
       DATE_PART('doy', added_date) AS day_of_year
FROM products;

-- 5. Truncate added_date to the start of the year
SELECT product_name, added_date,
       DATE_TRUNC('year', added_date) AS year_start
FROM products;

-- 6. Truncate added_date to the start of the quarter
SELECT product_name, added_date,
       DATE_TRUNC('quarter', added_date) AS quarter_start
FROM products;

-- 7. Count how many products were added in each month using DATE_TRUNC
SELECT DATE_TRUNC('month', added_date) AS month_start,
       COUNT(*) AS total_products
FROM products
GROUP BY month_start
ORDER BY month_start;

-- 8. Add 15 days to added_date to get a follow-up date

SELECT product_name, added_date,
       added_date + INTERVAL '15 days' AS follow_up_date
FROM products;



-- 9. Subtract 10 days from added_date to find the pre-launch date
SELECT product_name, added_date,
       added_date - INTERVAL '10 days' AS pre_launch_date
FROM products;

-- 10. Add 1 year and 2 months to added_date for warranty expiry
SELECT product_name, added_date,
       added_date + INTERVAL '1 year 2 months' AS warranty_expiry
FROM products;

-- 11. Calculate the exact gap in days between added_date and 3 months later
SELECT product_name, added_date,
       (added_date + INTERVAL '3 months')::date AS after_3_months,
       (added_date + INTERVAL '3 months')::date - added_date AS gap_days
FROM products;

-- 12. Retrieve the current time without time zone using LOCALTIME
SELECT LOCALTIME AS local_current_time;

-- 13. Add 2 hours and 30 minutes to the current time
SELECT CURRENT_TIME AS now_time,
       CURRENT_TIME + INTERVAL '2 hours 30 minutes' AS future_time;

-- 14. Convert a slash-separated string ('15/08/2025') to a DATE
SELECT TO_DATE('15/08/2025', 'DD/MM/YYYY') AS independence_date;

-- 15. Convert a month-name string ('Dec 25, 2026') to a DATE and add 7 days
SELECT TO_DATE('Dec 25, 2026', 'Mon DD, YYYY') AS base_date,
       TO_DATE('Dec 25, 2026', 'Mon DD, YYYY') + INTERVAL '7 days' AS next_week_date;