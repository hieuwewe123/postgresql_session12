CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_log (
    log_id SERIAL PRIMARY KEY,
    order_id INT,
    action_time TIMESTAMP
);

INSERT INTO products (name, price, stock) VALUES
('iPhone 15', 25000000, 5),
('AirPods Pro', 6500000, 10);

BEGIN;

INSERT INTO orders (product_id, quantity)
VALUES (1, 2)
RETURNING order_id INTO v_order_id;

UPDATE products 
SET stock = stock - 2
WHERE product_id = 1;

INSERT INTO order_log (order_id, action_time)
VALUES (v_order_id, NOW());

COMMIT;

BEGIN;

DECLARE
    v_order_id INT;
BEGIN
    INSERT INTO orders (product_id, quantity)
    VALUES (1, 10)
    RETURNING order_id INTO v_order_id;

    UPDATE products 
    SET stock = stock - 10
    WHERE product_id = 1;

    IF (SELECT stock FROM products WHERE product_id = 1) < 0 THEN
        RAISE EXCEPTION 'Không đủ hàng tồn kho';
    END IF;

    INSERT INTO order_log (order_id, action_time)
    VALUES (v_order_id, NOW());

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE NOTICE 'Giao dịch đã hủy do không đủ tồn kho';
END;

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_log;