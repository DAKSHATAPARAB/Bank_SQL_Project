select * from accounts;
select * from cards;
select * from loans;
select * from transactions;
-- store procedure/ function
---------------------------------------------------------
-- 1. Get Account Balance Function
CREATE OR REPLACE FUNCTION get_balance(
    p_account_no BIGINT
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_balance NUMERIC;
BEGIN

    SELECT balance
    INTO v_balance
    FROM accounts
    WHERE account_no = p_account_no  ;

    RETURN v_balance;

END;
$$;

SELECT get_balance(5000004);
-- DROP FUNCTION get_balance(INT);

---------------------------------------------------------------------

-- 2. Total Transactions Function

CREATE OR REPLACE FUNCTION get_transaction_count(
    p_account_no BIGINT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_count INT;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM transactions
    WHERE account_no = p_account_no;

    RETURN v_count;

END;
$$;

SELECT get_transaction_count(5000003);
-- DROP FUNCTION get_transaction_count(INT);

---------------------------------------------------------------------
-- 3. Total Loan Amount Function

CREATE OR REPLACE FUNCTION get_total_loan(
    p_customer_id INT
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_total_loan NUMERIC;
BEGIN

    SELECT COALESCE(SUM(loan_amount),0)
    INTO v_total_loan
    FROM loans
    WHERE customer_id = p_customer_id;

    RETURN v_total_loan;

END;
$$;


SELECT get_total_loan(2);

-------------------------------------------------------------------------------------------

-- 4. Card Expiry Check Function

CREATE OR REPLACE FUNCTION card_expiry_status(
    p_card_id INT
)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
DECLARE
    v_expiry_date DATE;
BEGIN

    SELECT expiry_date
    INTO v_expiry_date
    FROM cards
    WHERE card_id = p_card_id;

    IF v_expiry_date < CURRENT_DATE THEN
        RETURN 'Expired';
    ELSE
        RETURN 'Active';
    END IF;

END;
$$;

select  card_expiry_status(2014-05-21);


--------------------------------------------------------------------------------------

-- 5. Customer Risk Category Function

CREATE OR REPLACE FUNCTION customer_risk_category(
    p_customer_id INT
)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
DECLARE
    v_total_loan NUMERIC;
BEGIN

    SELECT COALESCE(SUM(loan_amount),0)
    INTO v_total_loan
    FROM loans
    WHERE customer_id = p_customer_id;

    IF v_total_loan < 500000 THEN
        RETURN 'Low Risk';

    ELSIF v_total_loan < 2000000 THEN
        RETURN 'Medium Risk';

    ELSE
        RETURN 'High Risk';

    END IF;

END;
$$;

SELECT customer_risk_category(10);

-----------------------------------------------------------------------------------------
---------------------------------------
---------------------------------------
 -- VIEW 
 --------------------------------------
----------------------------------------

-- 1. Customer Account Summary View
 
CREATE VIEW customer_account_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    a.account_no,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

SELECT * FROM customer_account_summary;

-----------------------------------------------------------
-- 2. Loan Summary View

CREATE VIEW loan_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    l.loan_id,
    l.loan_type,
    l.loan_amount,
    l.loan_status
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id;

SELECT * FROM loan_summary;

---------------------------------------------------------------

-- 3. Transaction Report View
CREATE VIEW transaction_report AS
SELECT
    c.customer_name,
    a.account_no,
    t.transaction_id,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_no = t.account_no;

SELECT * FROM transaction_report;

------------------------------------------------------------------------------
------------------------------------
------------------------------------
-- TRIGGERS
------------------------------------
------------------------------------
--------------------------------------------------------------------------------
-- 1. Loan Amount Validation Trigger - Loan amount 0 ya negative insert na ho.

CREATE OR REPLACE FUNCTION validate_loan_amount()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF NEW.loan_amount <= 0 THEN
        RAISE EXCEPTION 'Loan amount must be greater than zero';
    END IF;

    RETURN NEW;

END;
$$;

------------------------------------------
CREATE TRIGGER trg_vaidate_loan
BEFORE INSERT OR UPDATE
ON loans
FOR EACH ROW
EXECUTE FUNCTION validate_loan_amount();

------------------------------------------
INSERT INTO loans (
    loan_id,
    customer_id,
	loan_type,
    loan_amount,
	loan_status
)
VALUES (
    5342,
    1,
	'Home Loan',
    -500000,
	'Approved'
	
);
---------------------------------------------------------------------------------------
-- 2. Prevent Negative Balance - Account balance 0 se kam nahi hona chahiye.

CREATE OR REPLACE FUNCTION check_negative_balance()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF NEW.balance < 0 THEN
        RAISE EXCEPTION 'Balance cannot be negative';
    END IF;

    RETURN NEW;

END;
$$;

----------------------------------------
CREATE TRIGGER trg_negative_balance
BEFORE UPDATE
ON accounts
FOR EACH ROW
EXECUTE FUNCTION check_negative_balance();

-----------------------------------------------

UPDATE accounts
SET balance = -1000
WHERE account_no = 5000006;