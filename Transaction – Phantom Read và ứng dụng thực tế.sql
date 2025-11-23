CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    total_amount NUMERIC(12,2),
    order_date TIMESTAMP DEFAULT NOW()
);

INSERT INTO customers (name, email) VALUES ('Khách A', 'a@gmail.com');
INSERT INTO products (name, price, stock) VALUES ('iPhone', 25000000, 100);

INSERT INTO orders (customer_id, product_id, quantity, total_amount)
VALUES 
(1, 1, 3, 75000000),
(1, 1, 4, 100000000),
(1, 1, 2, 50000000);

BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;

INSERT INTO orders (customer_id, product_id, quantity, total_amount)
VALUES (1, 1, 10, 250000000);
COMMIT;

BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;

INSERT INTO orders (customer_id, product_id, quantity, total_amount)
VALUES (1, 1, 15, 375000000);
COMMIT;

BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
SELECT COUNT(*) FROM orders WHERE quantity > 5;
COMMIT;

INSERT INTO orders (customer_id, product_id, quantity, total_amount)
VALUES (1, 1, 20, 500000000);
COMMIT;

SELECT order_id, quantity FROM orders ORDER BY order_id;