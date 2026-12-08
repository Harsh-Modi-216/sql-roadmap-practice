INSERT INTO customers (customer_id, name) VALUES (1, 'Ada');
INSERT INTO customers (customer_id, name) VALUES (1, 'Grace');
-- ERROR: duplicate key value violates unique constraint "customers_pkey"

INSERT INTO customers (customer_id, name) VALUES (NULL, 'Linus');
-- ERROR: null value in column "customer_id" violates not-null constraint