



-- Advanced Query

-- 1. Find transactions whose amount is greater than the average transaction amount of that account.
SELECT *
FROM transactions t
WHERE amount >
(
    SELECT AVG(amount)
    FROM transactions
    WHERE account_no = t.account_no
);

-- 2. Find customers having more transactions than the average transaction count of all customers.

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_no = t.account_no
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(t.transaction_id) >
(
    SELECT AVG(transaction_count)
    FROM
    (
        SELECT COUNT(*) AS transaction_count
        FROM accounts a
        JOIN transactions t
        ON a.account_no = t.account_no
        GROUP BY a.customer_id
    ) AS avg_transactions
);

-- 3.Find next transaction amount using LEAD().

SELECT 
    transaction_id,
    account_no,
    amount,
    LEAD(amount) OVER
    (
        ORDER BY transaction_date
    ) AS next_transaction_amount
FROM transactions;

-- 4.Find top 3 highest balances using DENSE_RANK().

SELECT *
FROM
(
    SELECT 
        account_no,
        balance,
        DENSE_RANK() OVER
        (
            ORDER BY balance DESC
        ) AS balance_rank
    FROM accounts
) ranked_accounts
WHERE balance_rank <= 3;

-- 5.Calculate running total account-wise using PARTITION BY.

SELECT 
    transaction_id,
    account_no,
    amount,
    SUM(amount) OVER
    (
        PARTITION BY account_no
        ORDER BY transaction_date
    ) AS running_total
FROM transactions;

-- 6.Find latest transaction account-wise using ROW_NUMBER() with PARTITION BY.

SELECT *
FROM
(
    SELECT 
        transaction_id,
        account_no,
        amount,
        transaction_date,
        ROW_NUMBER() OVER
        (
            PARTITION BY account_no
            ORDER BY transaction_date DESC
        ) AS rn
    FROM transactions
) latest_transactions
WHERE rn = 1;

-- 7.Calculate total approved loan amount using CTE.

WITH approved_loans AS
(
    SELECT loan_amount
    FROM loans
    WHERE loan_status = 'Approved'
)

SELECT SUM(loan_amount) AS total_approved_loan_amount
FROM approved_loans;

-- 8. Find top transaction customers using CTE

WITH customer_transactions AS
(
    SELECT 
        c.customer_id,
        c.customer_name,
        SUM(t.amount) AS total_transaction_amount
    FROM customers c
    JOIN accounts a
    ON c.customer_id = a.customer_id
    JOIN transactions t
    ON a.account_no = t.account_no
    GROUP BY c.customer_id, c.customer_name
)

SELECT *
FROM customer_transactions
ORDER BY total_transaction_amount DESC
LIMIT 5;


-- 9. Find customers having maximum account balance using nested query

SELECT 
    c.customer_name,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance =
(
    SELECT MAX(balance)
    FROM accounts
);

-- 10.Find accounts whose balance is equal to overall maximum balance using nested query.


SELECT *
FROM accounts
WHERE balance =
(
    SELECT MAX(balance)
    FROM accounts
);

-- 11. Find branch-wise average, maximum, and minimum balance together.

SELECT 
    branch_name,
    AVG(balance) AS avg_balance,
    MAX(balance) AS max_balance,
    MIN(balance) AS min_balance
FROM accounts
GROUP BY branch_name;

-- 12.Calculate city-wise total customers and total balances together.

SELECT 
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
GROUP BY c.city;

-- 13.Find month-wise transaction growth.

SELECT 
    EXTRACT(YEAR FROM transaction_date) AS year,
    EXTRACT(MONTH FROM transaction_date) AS month,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY 
    EXTRACT(YEAR FROM transaction_date),
    EXTRACT(MONTH FROM transaction_date)
ORDER BY year, month;

-- 14.Find customers who joined in the last 1 year.

SELECT *
FROM customers
WHERE join_date >= CURRENT_DATE - INTERVAL '1 year';

-- 15.Calculate total balance city-wise using customers and accounts tables.

SELECT 
    c.city,
    SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
GROUP BY c.city;

-- 16.Show city-wise total approved loan amount.

SELECT 
    c.city,
    SUM(l.loan_amount) AS total_approved_loan_amount
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id
WHERE l.loan_status = 'Approved'
GROUP BY c.city;

-- 17.Find customers having balance equal to maximum balance.

SELECT 
    c.customer_name,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance =
(
    SELECT MAX(balance)
    FROM accounts
);

-- 18.Find customers who never took loans.

SELECT *
FROM customers
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM loans
);

-- 19. Find active accounts summary using CTE.

WITH active_accounts AS
(
    SELECT *
    FROM accounts
    WHERE account_status = 'Active'
)

SELECT 
    COUNT(*) AS total_active_accounts,
    SUM(balance) AS total_active_balance,
    AVG(balance) AS avg_active_balance
FROM active_accounts;

-- 20. Rank customers based on account balance using RANK().

SELECT 
    c.customer_name,
    a.balance,
    RANK() OVER
    (
        ORDER BY a.balance DESC
    ) AS balance_rank
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;



