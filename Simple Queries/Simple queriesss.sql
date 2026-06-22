

-- simple queries
-- 1. Find pending KYC customers
SELECT *
FROM customers
WHERE kyc_status = 'Pending';
-- 2. Find customers from Pune and Mumbai
SELECT *
FROM customers
WHERE city IN ('Pune', 'Mumbai');
-- 3. Calculate average balance
SELECT AVG(balance) AS average_balance
FROM accounts;
-- 4. Find accounts with balance between 50k and 2 lakh
SELECT *
FROM accounts
WHERE balance BETWEEN 50000 AND 200000;
-- 5. Find withdrawal transactions
SELECT *
FROM transactions
WHERE transaction_type = 'Withdrawal';
-- 6. Count failed transactions
SELECT COUNT(*) AS failed_transactions
FROM transactions
WHERE transaction_status = 'Failed';
-- 7. Find lowest loan amount
SELECT MIN(loan_amount) AS lowest_loan_amount
FROM loans;
-- 8. Find EMI greater than 20,000
SELECT *
FROM loans
WHERE emi > 20000;
-- 9. Show account number and card type

SELECT account_no, card_type
FROM cards;
-- 10. Sort cards by card type

SELECT *
FROM cards
ORDER BY card_type;

-- 11. Find customers from Mumbai
SELECT *
FROM customers
WHERE city = 'Mumbai';
-- 12. Show customer name and city only
SELECT customer_name, city
FROM customers;
-- 13. Sort accounts by balance descending
SELECT *
FROM accounts
ORDER BY balance DESC;
-- 14. Count customers city-wise

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;
-- 15. Find customers whose name starts with A
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';
-- 16. Find transactions between two dates
SELECT *
FROM transactions
WHERE transaction_date 
BETWEEN '2024-01-01' AND '2024-12-31';
-- 17. Find top 5 highest loan amounts

SELECT *
FROM loans
ORDER BY loan_amount DESC
LIMIT 5;
-- 18. Find branches having more than 50 accounts

SELECT branch_name, COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch_name
HAVING COUNT(*) > 50;
-- 19. Find branches where average balance is above 2 lakh
SELECT branch_name, AVG(balance) AS avg_balance
FROM accounts
GROUP BY branch_name
HAVING AVG(balance) > 200000;
-- 20. Find customers having multiple accounts
SELECT customer_id, COUNT(*) AS total_accounts
FROM accounts
GROUP BY customer_id
HAVING COUNT(*) > 1;