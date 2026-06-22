CREATE TABLE cards (
    card_id INT PRIMARY KEY,
    account_no BIGINT,
    card_type VARCHAR(20),
    expiry_date DATE,
    card_status VARCHAR(20),

    FOREIGN KEY (account_no)
    REFERENCES accounts(account_no)
);

select * from cards;