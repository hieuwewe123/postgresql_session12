CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC
);

INSERT INTO accounts (account_name, balance) VALUES
('Nguyễn Văn An', 10000000),
('Trần Thị Bình', 5000000);

SELECT * FROM accounts ORDER BY account_id;

-- Chuyển tiền hợp lệ (3,000,000 từ An sang Bình)
BEGIN;

UPDATE accounts SET balance = balance - 3000000 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 3000000 WHERE account_id = 2;

COMMIT;

SELECT * FROM accounts ORDER BY account_id;

-- Chuyển tiền không hợp lệ (15,000,000 từ An sang Bình)
BEGIN;

DO $$
DECLARE
    v_amount NUMERIC := 15000000;
    v_balance NUMERIC;
BEGIN
    SELECT balance INTO v_balance FROM accounts WHERE account_id = 1;
    
    IF v_balance < v_amount THEN
        RAISE NOTICE 'Không đủ tiền, giao dịch bị hủy';
        ROLLBACK;
    ELSE
        UPDATE accounts SET balance = balance - v_amount WHERE account_id = 1;
        UPDATE accounts SET balance = balance + v_amount WHERE account_id = 2;
        COMMIT;
    END IF;
END $$;

SELECT * FROM accounts ORDER BY account_id;