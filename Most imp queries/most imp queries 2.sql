-----------------------------------------------------------------
select * from customers;
---------------------
---------------------
-- INDEXES
--------------------
--------------------

-- 1. Account Number Index - Account search fast karne ke liye.
CREATE INDEX idx_account_no
ON accounts(account_no);

SELECT *
FROM accounts
WHERE account_no = 5000001;

------------------------------------------------------------------------

-- 2. Transaction Date Index - Date-wise transaction reports fast karne ke liye.

CREATE INDEX idx_transaction_date
ON transactions(transaction_date);

SELECT *
FROM transactions
WHERE transaction_date >= '2025-01-01';

-------------------------------------------------------------------------
-- 3. Customer ID Index on Loans - Customer ke loans quickly fetch karne ke liye.

CREATE INDEX idx_loan_customer
ON loans(customer_id);

SELECT *
FROM loans
WHERE customer_id = 1001;

--------------------------------------------------------------------------
---------------------
---------------------
-- TRANSACTION
---------------------
---------------------

-- 1. Ek account se paisa deduct aur dusre account mein add karna.

BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_no = 50001;

UPDATE accounts
SET balance = balance + 5000
WHERE account_no = 50002;

COMMIT;

-- ROLLBACK;

----------------------------------------------------------------------
-----------------------
-----------------------
-- ERROR HANDLING
-----------------------
-----------------------
-- 1. Invalid withdrawal amount ko handle karna.

CREATE OR REPLACE FUNCTION withdraw_check(
    p_balance NUMERIC,
    p_amount NUMERIC
)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
BEGIN

    IF p_amount > p_balance THEN
        RAISE EXCEPTION 'Insufficient Balance';
    END IF;

    RETURN 'Withdrawal Allowed';

EXCEPTION
    WHEN OTHERS THEN
        RETURN SQLERRM;
END;
$$;

------------------
SELECT withdraw_check(10000,5000);
------------------
SELECT withdraw_check(1000,5000);