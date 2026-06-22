-- Medium Level Query

-- 1. Show account types sorted by average balance.
SELECT 
    account_type,
    AVG(balance) AS avg_balance
FROM accounts
GROUP BY account_type
ORDER BY avg_balance DESC;

-- 2. Display loan statuses sorted by total loan amount.
SELECT 
    loan_status,
    SUM(loan_amount) AS total_loan_amount
FROM loans
GROUP BY loan_status
ORDER BY total_loan_amount DESC;

-- 3. Display customer name with total transaction amount
SELECT 
    c.customer_name,
    SUM(t.amount) AS total_transaction_amount
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_no = t.account_no
GROUP BY c.customer_name
ORDER BY total_transaction_amount DESC;

-- 4. Show customer name with account type and balance

SELECT 
    c.customer_name,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- 5. Find transactions above average transaction amount
SELECT *
FROM transactions
WHERE amount >
(
    SELECT AVG(amount)
    FROM transactions
);

-- 6. Find customers whose loan amount is greater than average loan amount

SELECT 
    c.customer_name,
    l.loan_amount
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id
WHERE l.loan_amount >
(
    SELECT AVG(loan_amount)
    FROM loans
);

-- 7. Calculate total account balance
SELECT SUM(balance) AS total_account_balance
FROM accounts;

-- 8. Find minimum EMI amount
SELECT MIN(emi) AS minimum_emi
FROM loans;

-- 9. Show transaction status as Successful or Unsuccessful

SELECT 
    transaction_id,
    transaction_status,
    CASE
        WHEN transaction_status = 'Success' THEN 'Successful'
        ELSE 'Unsuccessful'
    END AS status_message
FROM transactions;

-- 10. Display account status message using CASE WHEN

SELECT 
    account_no,
    account_status,
    CASE
        WHEN account_status = 'Active' THEN 'Account is Active'
        ELSE 'Account is Inactive'
    END AS status_message
FROM accounts;

-- 11. Find customers who joined in 2024

SELECT *
FROM customers
WHERE EXTRACT(YEAR FROM join_date) = 2024;

-- 12. Calculate total transactions month-wise

SELECT 
    EXTRACT(MONTH FROM transaction_date) AS month,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY EXTRACT(MONTH FROM transaction_date)
ORDER BY month;

-- 13. Extract first 3 letters of branch name

SELECT 
    branch_name,
    SUBSTRING(branch_name, 1, 3) AS short_branch_name
FROM accounts;

-- 14. Concatenate customer name and city
SELECT 
    customer_name || ' - ' || city AS customer_details
FROM customers;

-- 15. Find square root of loan amount

SELECT 
    loan_id,
    loan_amount,
    SQRT(loan_amount) AS square_root
FROM loans;

-- 16.  Calculate power value of EMI

SELECT 
    loan_id,
    emi,
    POWER(emi, 2) AS emi_power
FROM loans;
-- 17. Find branches having highest total balance

SELECT 
    branch_name,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY branch_name
HAVING SUM(balance) =
(
    SELECT MAX(total_balance)
    FROM
    (
        SELECT SUM(balance) AS total_balance
        FROM accounts
        GROUP BY branch_name
    ) AS branch_totals
);

-- 18. Find transactions done in the current month

SELECT *
FROM transactions
WHERE EXTRACT(MONTH FROM transaction_date) = EXTRACT(MONTH FROM CURRENT_DATE)
AND EXTRACT(YEAR FROM transaction_date) = EXTRACT(YEAR FROM CURRENT_DATE);

-- 19. Find loan types having total loan amount greater than 50 lakh

-- 20.

