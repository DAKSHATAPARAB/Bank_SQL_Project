
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_no BIGINT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATE,
    transaction_status VARCHAR(20),

    FOREIGN KEY (account_no)
    REFERENCES accounts(account_no)
);

select * from transactions;