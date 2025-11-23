CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50) NOT NULL,
    balance NUMERIC(12,2) NOT NULL
);

INSERT INTO accounts (account_name, balance) VALUES 
('Nguyễn Văn An', 1000000.00);

BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT balance FROM accounts WHERE account_id = 1;
SELECT balance FROM accounts WHERE account_id = 1;
COMMIT;

BEGIN;
UPDATE accounts SET balance = 2000000.00 WHERE account_id = 1;
COMMIT;

BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT balance FROM accounts WHERE account_id = 1;
SELECT balance FROM accounts WHERE account_id = 1;
COMMIT;

BEGIN;
UPDATE accounts SET balance = 3000000.00 WHERE account_id = 1;
COMMIT;

SELECT * FROM accounts;