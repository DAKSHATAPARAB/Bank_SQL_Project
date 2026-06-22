CREATE TABLE accounts (
    account_no BIGINT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),
    branch_name VARCHAR(50),
    balance DECIMAL(12,2),
    account_status VARCHAR(20),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

select * from accounts;