
CREATE TABLE products;
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name  VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5,2)
);

INSERT INTO products(product_name,category,price,quantity,added_date,discount_rate)
  VALUES
        ('Laptop','Electronics',75000.50,10,'2024-01-15',10.00),
        ('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
        ('Headphones', 'Accessories', 1500.75, 50, '2024-03-05', 15.00),
        ('Office Chair', 'Furniture', 5500.00, 20, '2023-12-01', 20.00),
        ('Desk', 'Furniture', 8000.00, 15, '2023-11-20', 12.00),
        ('Monitor', 'Electronics', 12000.00, 8, '2024-01-10', 8.00),
        ('Printer', 'Electronics', 9500.50, 5, '2024-02-01', 7.50),
        ('Mouse', 'Accessories', 750.00, 40, '2024-03-10', 10.00),
        ('Keyboard', 'Accessories', 1250.00, 35, '2024-03-18', 10.00),
        ('Tablet', 'Electronics', 30000.00, 12, '2024-02-28', 5.00);


--Total quantity Available of all products
SELECT SUM(quantity) as total_quantity
FROM products;


SELECT SUM(quantity) as quantity_of_ele
FROM products
WHERE category = 'Electronics' AND price >20000
;

--total no of products
SELECT COUNT(*) as total_products
FROM products;


--COUNT WITH CERTAIN CONDITION

SELECT COUNT(*) as PHONE_products
FROM products
WHERE product_name LIKE '%phone%';

--avg price of products

SELECT  AVG(price) as avg_price
FROM products;

--avg price of products with cond
SELECT  AVG(price) as avg_price
FROM products
WHERE category = 'Accessories' OR added_date > '2024-02-01';


SELECT category,SUM(quantity), AVG(price) as avg_price
FROM products
WHERE category = 'Accessories' OR added_date > '2024-02-01'
GROUP BY category;

SELECT SUM(quantity), AVG(price) as avg_price
FROM products
WHERE category = 'Accessories' OR added_date > '2024-02-01'
;

SELECT MAX(price) AS max_price,
       MIN(price) as min_price
 FROM products;


 --- get all the category in uppercase

 SELECT UPPER(category) AS  Category_Capital
 FROM products;

 --- get all the category in lowercase

 SELECT LOWER(category) AS  Category_Capital
 FROM products;

-- Join Product name and category text with hypen.
SELECT CONCAT(product_name,'-',category) as product_details
FROM products;

SELECT UPPER(CONCAT(product_name,'-',category) ) as product_details
FROM products;

---extract the first five character from product_name

SELECT SUBSTRING(product_name,1,5) as short_name
from products;

-----count length

SELECT product_name, LENGTH(product_name) as word_length
from products;

--remove leading and trailing spaces from string

SELECT length(trim('  Monitor  ')) AS Trimmed_Text;

SELECT LENGTH('  Monitor  ') AS Trimmed_Text;

  --Replace the word "phone" with "device" in product names

  SELECT REPLACE(product_name,'phone','device') AS updated
  FROM products; 

-- GET THE last 3 CHARACTERS FROM CATEGORY
  SELECT RIGHT(category,3) AS  Category_Capital
 FROM products;

--- GET THE FIRST 3 CHARACTERS FROM CATEGORY

SELECT LEFT(product_name,3) AS  Category_Capital
 FROM products;

--UPPER() and LOWER() — Case Conversion

SELECT 
    product_name,
    UPPER(product_name) AS upper_name,
    LOWER(category) AS lower_category
FROM products
LIMIT 3;

 --CONCAT() or || — Combining Strings


 SELECT 
    CONCAT(product_name, ' (', category, ') - ₹', price) AS product_label
FROM products
WHERE category = 'Furniture';

---LENGTH() — Counting Characters
SELECT 
    product_name,
    LENGTH(product_name) AS char_count
FROM products
ORDER BY char_count DESC
LIMIT 4;

--SUBSTRING() — Extracting Part of a String
SELECT 
    product_name,
    category,
    CONCAT(UPPER(SUBSTRING(category FROM 1 FOR 3)), '-', product_id) AS sku_code
FROM products
LIMIT 4;

--SPLIT_PART() — Splitting Strings by a Delimiter

SELECT 
    product_name,
    SPLIT_PART(product_name, ' ', 1) AS first_word,
    SPLIT_PART(product_name, ' ', 2) AS second_word
FROM products
WHERE product_name LIKE '% %';