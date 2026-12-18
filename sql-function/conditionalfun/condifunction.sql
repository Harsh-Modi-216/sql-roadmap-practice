SELECT * FROM products;
/* 1. CASE Function - Categorizing Based on Conditions
We will categorize products into price ranges:

Expensive if the price is greater than or equal to 50,000.
Moderate if the price is between 10,000 and 49,999.
Affordable if the price is less than 10,000.
*/

SELECT product_name,
       price,
       CASE
           WHEN price >= 50000 THEN 'Expensive'
           WHEN price >= 10000 THEN 'Moderate'
           ELSE 'Affordable'
       END AS price_category
FROM products;

/* 2. CASE with AND & OR Operators - Stock Status
We will classify products based on quantity available:

In Stock if quantity is 10 or more.
Limited Stock if quantity is between 5 and 9.
Out of Stock Soon if quantity is less than 5.
*/

SELECT product_name,
       quantity,
       CASE
           WHEN quantity >= 10 THEN 'In Stock'
           WHEN quantity >= 5 AND quantity <= 9 THEN 'Limited Stock'
           ELSE 'Out of Stock Soon'
       END AS stock_status
FROM products;

/* 3. CASE with LIKE Operator - Category Classification
Check if the category name contains "Electronics" or "Furniture" using LIKE.
*/
SELECT product_name,
       category,
       CASE
           WHEN category LIKE '%Electronics%' THEN 'Electronics Item'
           WHEN category LIKE '%Furniture%' THEN 'Furniture Item'
           ELSE 'Other Category'
       END AS category_type
FROM products;

/* 4. CASE with Multiple Columns (AND / OR) - Priority Restock Alert
Flag products that need urgent restocking based on both quantity and price:
- 'Urgent Restock' if quantity is less than 10 AND price is greater than 10,000.
- 'Normal Restock' if quantity is less than 10 AND price is 10,000 or less.
- 'Sufficient Stock' otherwise.
*/
SELECT product_name,
       price,
       quantity,
       CASE
           WHEN quantity < 10 AND price > 10000 THEN 'Urgent Restock'
           WHEN quantity < 10 AND price <= 10000 THEN 'Normal Restock'
           ELSE 'Sufficient Stock'
       END AS restock_priority
FROM products;

/* 5. CASE with Discount Calculation - Final Selling Price
Apply a tiered discount based on product price:
- 15% discount if price >= 40,000.
- 10% discount if price is between 10,000 and 39,999.
- 5% discount if price < 10,000.
*/
SELECT product_name,
       price,
       CASE
           WHEN price >= 40000 THEN ROUND(price * 0.85, 2)
           WHEN price >= 10000 THEN ROUND(price * 0.90, 2)
           ELSE ROUND(price * 0.95, 2)
       END AS discounted_price
FROM products;

/* 6. CASE with Date Comparison - Product Age / Arrival Status
Classify products based on when they were added:
- 'New Arrival' if added in 2024 or later.
- 'Older Stock' if added before 2024.
*/
SELECT product_name,
       added_date,
       CASE
           WHEN added_date >= '2024-01-01' THEN 'New Arrival'
           ELSE 'Older Stock'
       END AS arrival_status
FROM products;
//////
-- COALESCE() (returns the first non-NULL value)
SELECT product_id, product_name, temp_delta,
 COALESCE(temp_delta, 0) AS safe_delta
  FROM products;

-- NULLIF() (returns NULL if two values are equal, otherwise returns the first)
SELECT product_id, product_name, temp_delta,
 NULLIF(temp_delta, 0.00) AS non_zero_delta
  FROM products;

-- -- NULLIF() to prevent divide-by-zero errors
-- SELECT product_id, product_name, price,
--  ROUND(price / NULLIF(temp_delta, 0.00), 2) AS price_per_delta
--   FROM products;

-- COALESCE() combined with NULLIF()
SELECT product_id, product_name, temp_delta,
 COALESCE(NULLIF(temp_delta, 0.00), -1.00) AS replaced_zero
  FROM products;

-- GREATEST() (returns the largest value from the list)
SELECT product_id, product_name, price,
 GREATEST(price, 100.00) AS min_floor_price
  FROM products;

-- LEAST() (returns the smallest value from the list)
SELECT product_id, product_name, price,
 LEAST(price, 500.00) AS capped_price
  FROM products;