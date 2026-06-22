CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    city VARCHAR(50),
    mobile_no VARCHAR(15),
    kyc_status VARCHAR(20),
    join_date DATE
);

select * from customers;