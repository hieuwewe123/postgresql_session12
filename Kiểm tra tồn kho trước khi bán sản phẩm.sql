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

CREATE OR REPLACE FUNCTION check_stock_before_sale()
RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT stock FROM products WHERE product_id = NEW.product_id) < NEW.quantity THEN
        RAISE EXCEPTION 'Không đủ hàng tồn kho! Sản phẩm ID % chỉ còn % đơn vị, yêu cầu % đơn vị',
            NEW.product_id,
            (SELECT stock FROM products WHERE product_id = NEW.product_id),
            NEW.quantity;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_stock
    BEFORE INSERT ON sales
    FOR EACH ROW
    EXECUTE FUNCTION check_stock_before_sale();

INSERT INTO products (name, stock) VALUES
('iPhone 15', 10),
('Samsung Galaxy S24', 5),
('MacBook Air M2', 3);

INSERT INTO sales (product_id, quantity) VALUES
(1, 3),
(2, 4);

INSERT INTO sales (product_id, quantity) VALUES
(1, 9),
(3, 5);

SELECT * FROM sales;