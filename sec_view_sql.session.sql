
select * from tb_customer_data;
select * from tb_product_info;
select * from tb_order_details;

CREATE VIEW  order_summary AS
SELECT
    o.ord_id,
    o.date,
    p.prod_name,
    c.cust_name,
    (p.price * o.quantity) - ((p.price * o.quantity) * disc_percent::float / 100) AS cost
    /*If price = 800, quantity = 2, and disc_percent = 10:
    Gross total: 800 * 2 = 1600
    Discount: 1600 * 10 / 100 = 160
    Final cost: 1600 - 160 = 1440*/
FROM tb_customer_data c
JOIN tb_order_details o ON o.cust_id = c.cust_id
JOIN tb_product_info p ON p.prod_id = o.prod_id;

DROP VIEW order_summary_1;
DROP VIEW order_summary ;

select * from order_summary;

