Use banking_db ;

-- count row in each table 
SELECT 
    COUNT(*) AS Accounts
FROM
    accounts;
SELECT 
    COUNT(*) AS Branches
FROM
    branches;
SELECT 
    COUNT(*) AS Cards
FROM
    cards;
SELECT 
    COUNT(*) AS Customers
FROM
    customers;
SELECT 
    COUNT(*) AS Loans
FROM
    loans;
SELECT 
    COUNT(*) AS Merchant
FROM
    merchant_accounts;
SELECT 
    COUNT(*) AS Transactions
FROM
    transactions;

-----------------------------------------------------------------------------
-- Check Duplicate Entry Exists or not (Using Primary Key)
-- Accounts
SELECT 
    id, COUNT(*)
FROM
    accounts
GROUP BY id
HAVING COUNT(*) > 1; 

-- Branches
SELECT 
    id, COUNT(*)
FROM
    branches
GROUP BY id
HAVING COUNT(*) > 1;

-- Cards 
SELECT 
    id, COUNT(*)
FROM
    cards
GROUP BY id
HAVING COUNT(*) > 1;

-- Customers 
SELECT 
    id, COUNT(*)
FROM
    customers
GROUP BY id
HAVING COUNT(*) > 1;

-- Loans
SELECT 
    id, COUNT(*)
FROM
    loans
GROUP BY id
HAVING COUNT(*) > 1;

-- Merchants 
SELECT 
    id, COUNT(*)
FROM
    merchant_accounts
GROUP BY id
HAVING COUNT(*) > 1;

-- Transactions
SELECT 
    id, COUNT(*)
FROM
    transactions
GROUP BY id
HAVING COUNT(*) > 1; 

------------------------------------------------------------
-- Check Data type 
SELECT 
    TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM
    INFORMATION_SCHEMA.COLUMNS
WHERE
    TABLE_NAME IN ('accounts' , 'branches',
        'cards',
        'customers',
        'loans',
        'merchant_accounts',
        'transactions')
ORDER BY TABLE_NAME;

-----------------------------------------------
-- Check Null value
SELECT 
    COUNT(*) AS Total_Rows,
    SUM(id IS NULL) AS Missing_id,
    SUM(account_number IS NULL) AS Missing_Account_Number,
    SUM(balance IS NULL) AS Missing_Balance,
    SUM(branch_id IS NULL) AS Missing_Branch_id,
    SUM(customer_id IS NULL) AS Missing_Customer_id,
    SUM(opened_date IS NULL) AS Missing_Date,
    SUM(status IS NULL) AS Missing_status,
    SUM(type IS NULL) AS Missing_Type
FROM
    accounts;

SELECT 
    COUNT(*) AS Total_Row,
    SUM(id IS NULL) AS Missing_id,
    SUM(email IS NULL) AS Missing_email,
    SUM(name IS NULL) AS Missing_Name,
    SUM(phone IS NULL) AS Missing_Phone,
    SUM(routing_number IS NULL) AS Missing_Routing
FROM
    branches;

SELECT 
    COUNT(*) AS Total_Row,
    SUM(id IS NULL) AS Missing_id,
    SUM(account_id IS NULL) AS Missing_account_id,
    SUM(amount IS NULL) AS Missing_amount,
    SUM(description IS NULL) AS Missing_description,
    SUM(date IS NULL) AS Missing_date,
    SUM(time IS NULL) AS Missing_time,
    SUM(type IS NULL) AS Missing_type
FROM
    transactions;

----------------------------------------------------------
-- Check Blank Values
SELECT 
    *
FROM
    transactions
WHERE
    id = '' OR account_id = ''
        OR amount = ''
        OR description = ''
        OR date = ''
        OR time = ''
        OR type = '';

 SELECT 
    *
FROM
    branches
WHERE
    id = '' OR email = '' OR name = ''
        OR phone = ''
        OR routing_number = '';    






