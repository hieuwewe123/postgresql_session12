CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE customer_log (
    log_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    action_time TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_new_customer()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO customer_log (customer_name, action_time)
    VALUES (NEW.name, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_insert_customer
    AFTER INSERT ON customers
    FOR EACH ROW
    EXECUTE FUNCTION log_new_customer();

INSERT INTO customers (name, email) VALUES
('Nguyễn Văn An', 'an@gmail.com'),
('Trần Thị Bình', 'binh@yahoo.com'),
('Lê Văn Cường', 'cuong@hotmail.com'),
('Phạm Minh Đức', 'duc@gmail.com');

SELECT * FROM customer_log;