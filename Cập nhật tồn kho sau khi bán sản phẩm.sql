CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    stock INT
);

CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT
);

INSERT INTO products (name, stock) VALUES
('iPhone 15', 10),
('Samsung Galaxy S24', 5),
('MacBook Air M2', 3);

CREATE OR REPLACE FUNCTION reduce_stock_after_sale()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_reduce_stock
    AFTER INSERT ON sales
    FOR EACH ROW
    EXECUTE FUNCTION reduce_stock_after_sale();

INSERT INTO sales (product_id, quantity) VALUES
(1, 2),
(2, 1),
(1, 3),
(3, 1);

SELECT p.product_id, p.name, p.stock, COALESCE(SUM(s.quantity),0) AS sold
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.name, p.stock
ORDER BY p.product_id;