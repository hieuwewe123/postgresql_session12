CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    price NUMERIC NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT,
    total_amount NUMERIC
);

INSERT INTO products (name, price) VALUES
('iPhone 15', 25000000),
('AirPods Pro', 6500000),
('MacBook Pro', 65000000);

CREATE OR REPLACE FUNCTION calc_total_amount()
RETURNS TRIGGER AS $$
BEGIN
    SELECT price * NEW.quantity INTO NEW.total_amount
    FROM products
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_calc_total
    BEFORE INSERT ON orders
    FOR EACH ROW
    EXECUTE FUNCTION calc_total_amount();

INSERT INTO orders (product_id, quantity) VALUES
(1, 2),
(2, 3),
(1, 1),
(3, 1);

SELECT 
    o.order_id,
    p.name,
    o.quantity,
    o.total_amount
FROM orders o
JOIN products p ON o.product_id = p.product_id;