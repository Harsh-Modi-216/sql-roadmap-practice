CREATE DATABASE numericfun;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10, 3),
    temp_delta DECIMAL(6, 2)
);

INSERT INTO products (product_id, product_name, price, temp_delta) VALUES
(1, 'Notebook', 49.678, -4.20),
(2, 'Pen Set', 120.234, 8.75),
(3, 'Desk Lamp', 899.500, 0.00),
(4, 'Mug', -15.800, -1.50),
(5, 'USB Hub', 649.125, 3.40),
(6, 'Mouse Pad', 199.999, -0.75),
(7, 'Mechanical Keyboard', 2450.456, 12.10),
(8, 'Sticky Notes', 35.050, 0.00),
(9, 'Monitor Stand', -120.450, -6.80),
(10, 'Webcam Cover', 75.891, 2.25);

SELECT * FROM products;

-- ROUND()
SELECT product_id, product_name, price, 
ROUND(price, 2) AS rounded_price 
FROM products;

-- CEIL()
SELECT product_id, product_name, price,
 CEIL(price) AS ceil_price 
 FROM products;

-- FLOOR()
SELECT product_id, product_name, price,
 FLOOR(price) AS floor_price
  FROM products;

-- ABS()
SELECT product_id, product_name, temp_delta,
ABS(temp_delta) AS abs_delta
 FROM products;

-- MOD()
/*SELECT product_id, product_name, price,
 MOD(CAST(price AS INT), 10) AS mod_10
  FROM products;*/

-- POWER()
SELECT product_id, product_name, temp_delta,
 POWER(ABS(temp_delta), 2) AS delta_squared
  FROM products;

  -- round + POWER()
SELECT product_id, product_name, temp_delta,
 ROUND(POWER(ABS(temp_delta), 2),2) AS delta_squared
  FROM products;

-- SQRT()
SELECT product_id, product_name, price,
 SQRT(ABS(price)) AS sqrt_abs_price
  FROM products;

-- round + SQRT()
SELECT product_id, product_name, price,
 ROUND(SQRT(ABS(price)),2 )AS sqrt_abs_price
  FROM products;
  
-- SIGN()
SELECT product_id, product_name, temp_delta,
 SIGN(temp_delta) AS delta_sign 
 FROM products;

-- TRUNC()
SELECT product_id, product_name, price,
 TRUNC(price, 2) AS trunc_price
  FROM products;
--///////more example

-- GREATEST()
SELECT product_id, product_name, price,temp_delta,
 GREATEST(ABS(price), ABS(temp_delta)) AS max_abs_val
  FROM products;

-- LEAST()
SELECT product_id, product_name, price,
 LEAST(ABS(price), ABS(temp_delta)) AS min_abs_val
  FROM products;