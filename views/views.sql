create database views;
CREATE TABLE tb_customer_data (
    cust_id   VARCHAR(10) PRIMARY KEY,
    cust_name VARCHAR(50),
    phone     BIGINT,
    email     VARCHAR(50),
    address   VARCHAR(250)
);
CREATE TABLE tb_product_info (
    prod_id   VARCHAR(10) PRIMARY KEY,
    prod_name VARCHAR(50),
    brand     VARCHAR(50),
    price     INT
);
CREATE TABLE tb_order_details (
    ord_id       BIGINT PRIMARY KEY,
    prod_id      VARCHAR(10) REFERENCES tb_product_info(prod_id),
    quantity     INTEGER,
    cust_id      VARCHAR(10) REFERENCES tb_customer_data(cust_id),
    disc_percent INT,
    date         DATE
);


INSERT INTO tb_customer_data (cust_id, cust_name, phone, email, address) VALUES
('C1', 'Mohan Kumar',   9900807090, 'mohan@demo.com',   'Bangalore'),
('C2', 'James Xavier',  8800905544, 'james@demo.com',   'Mumbai'),
('C3', 'Priyanka Verma',9900223333, 'priyanka@demo.com','Chennai'),
('C4', 'Eshal Maryam',  9900822111, 'eshal@demo.com',   'Delhi');

INSERT INTO tb_product_info (prod_id, prod_name, brand, price) VALUES
('P1', 'Samsung S22',     'Samsung', 800),
('P2', 'Google Pixel 6 Pro','Google',  900),
('P3', 'Sony Bravia TV',  'Sony',    600),
('P4', 'Dell XPS 17',     'Dell',    2000),
('P5', 'iPhone 13',       'Apple',   800),
('P6', 'Macbook Pro 16',  'Apple',   5000);

insert into tb_order_details values
(1, 'P1', 2, 'C1', 10, '01-01-2020'),
(2, 'P2', 1, 'C2', 0, '01-01-2020'),
(3, 'P2', 3, 'C3', 20, '02-01-2020'),
(4, 'P3', 1, 'C1', 0, '02-01-2020'),
(5, 'P3', 1, 'C1', 0, '03-01-2020'),
(6, 'P3', 4, 'C1', 25, '04-01-2020'),
(7, 'P3', 1, 'C1', 0, '05-01-2020'),
(8, 'P5', 1, 'C2', 0, '02-01-2020'),
(9, 'P5', 1, 'C3', 0, '03-01-2020'),
(10, 'P6', 1, 'C2', 0, '05-01-2020'),
(11, 'P6', 1, 'C3', 0, '06-01-2020'),
(12, 'P6', 5, 'C1', 30, '07-01-2020');

select * from tb_customer_data;
select * from tb_product_info;
select * from tb_order_details;


CREATE VIEW order_summary AS
SELECT
    o.ord_id,
    o.date,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) - ((p.price * o.quantity) * COALESCE(o.disc_percent, 0)::numeric / 100) AS cost
FROM tb_customer_data c
JOIN tb_order_details o ON o.cust_id = c.cust_id
JOIN tb_product_info p ON p.prod_id = o.prod_id;

select * from order_summary;

----what is main purpose of using view
 -- security. 
 -- To simplify complex SQL query.

 create ROLE james
 LOGIN
 PASSWORD 'james';

-- Creates or replaces the order_summary view with order ID, order date, product name, customer name, and discounted cost
CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.ord_id,
    o.date AS order_date,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) - ((p.price * o.quantity) * COALESCE(o.disc_percent, 0)::numeric / 100) AS cost
FROM tb_customer_data c
JOIN tb_order_details o ON o.cust_id = c.cust_id
JOIN tb_product_info p ON p.prod_id = o.prod_id;

alter view order_summary rename column date to order_date;

alter view order_summary rename  to order_summary_2;


select * from  order_summary_2;

