Use banking_db ;

-- Customer Analysis

-- How many customers are registered in the banking database?
SELECT 
    COUNT(*)
FROM
    customers;
    
-- Which customers have multiple bank accounts?
SELECT 
    c.id AS Customer_id, COUNT(a.id) AS Total_Account
FROM
    customers c
        JOIN
    accounts a ON c.id = a.customer_id
GROUP BY c.id
HAVING Total_Account > 1
ORDER BY Total_Account DESC;

-- Which customers are associated with the highest number of transactions?
SELECT 
    c.id AS Customer_id, COUNT(t.id) AS Highest_Transactions
FROM
    customers c
        JOIN
    accounts a ON c.id = a.customer_id
        JOIN
    transactions t ON a.id = t.account_id
GROUP BY c.id
ORDER BY Highest_Transactions DESC;

-- How can customer records be analysed to identify inactive customers?
SELECT 
    c.id AS customer_id, c.first_name, a.status
FROM
    customers c
        JOIN
    accounts a ON c.id = a.customer_id
WHERE
    a.status = 'closed';

-- Account Analysis

-- How many active and inactive bank accounts exist?
SELECT 
    status, COUNT(*)
FROM
    accounts
GROUP BY status;

-- What is the total balance across all accounts? 
SELECT 
    SUM(balance) AS Total_Balance
FROM
    accounts;
    
-- Which account types have the highest number of accounts?
SELECT 
    type, COUNT(*) AS Highest_Number
FROM
    accounts
GROUP BY type
ORDER BY Highest_Number DESC;

-- Which accounts have the highest and lowest balances?
SELECT 
    id, account_number, status, balance AS Highest
FROM
    accounts
GROUP BY id
ORDER BY Highest DESC
LIMIT 10;

SELECT 
    id, account_number, status ,balance AS Lowest
FROM
    accounts
GROUP BY id
ORDER BY Lowest asc
LIMIT 10;

-- Transaction Analysis

-- What is the total transaction amount?
SELECT 
    SUM(amount) AS Total_Amount
FROM
    transactions;
    
-- What is the total number of transactions by transaction type?
SELECT 
    type,
    COUNT(*) AS Total_No_Of_Transactions,
    SUM(amount) AS Total_Amount
FROM
    transactions
GROUP BY type
ORDER BY Total_No_Of_Transactions DESC;

-- Which accounts have the highest transaction activity?
SELECT 
    a.id,
    a.account_number,
    COUNT(account_id) AS Highet_Transactions,
    sum(amount) as Total_Amount 
FROM
    accounts a
        JOIN
    transactions t ON a.id = t.account_id
GROUP BY a.id
ORDER BY Highet_Transactions DESC
LIMIT 15;

-- How does transaction activity change over time?
SELECT 
    YEAR(date) AS transaction_year,
    MONTH(date) AS transaction_month,
    COUNT(*)
FROM
    transactions
GROUP BY YEAR(date) , MONTH(date)
ORDER BY transaction_month DESC;

-- What are the monthly transaction trends?
SELECT 
    DATE_FORMAT(date, '%y-%m') AS Month,
    COUNT(*) AS Total_Transactions,
    SUM(amount) AS Total_amount,
    ROUND(AVG(amount), 2) AS Avg_Amount
FROM
    transactions
GROUP BY Month;

-- Which transactions have unusually high amounts?
SELECT 
    id AS transaction_id, account_id, amount
FROM
    transactions
WHERE
    amount > (SELECT 
            AVG(amount) * 5
        FROM
            transactions)
GROUP BY id
ORDER BY amount DESC; 


-- Loan Analysis

-- What is the total loan amount issued?
SELECT 
    SUM(amount) AS Total_Loan_Amount
FROM
    loans;
    
-- How many loans are active, closed or in other statuses?
SELECT 
    status, COUNT(*) AS Total_Number
FROM
    loans
GROUP BY status
ORDER BY Total_Number DESC;

-- Which customers have the highest loan amounts?
SELECT 
    c.id AS Customer_Id,
    c.first_name,
    c.last_name,
    SUM(l.amount) AS Total_Loan_Amount,
    COUNT(l.id) AS Total_Loan
FROM
    customers c
        JOIN
    loans l ON c.id = l.customer_id
GROUP BY c.id , c.first_name , c.last_name
ORDER BY Total_Loan_Amount DESC
LIMIT 10;

-- What is the average loan interest rate?
SELECT 
    ROUND(AVG(interest_rate), 2) AS Avg_Loan_Int_rate
FROM
    loans;
    
-- Which loan terms are most common?
SELECT 
    term_months,
    COUNT(*) AS Total_Loan,
    SUM(amount) AS Total_Amount
FROM
    loans
GROUP BY term_months
ORDER BY Total_Loan DESC;

-- Which customers have a total loan amount higher than the average customer loan amount?
with 
  Customerloan as (
    select 
      customer_id, 
      sum(amount) as total_loan 
    from 
      loans 
    group by 
      customer_id
  ) 
select 
  customer_id, 
  total_loan 
from 
  Customerloan 
where 
  total_loan > (
    select 
      avg(amount) 
    from 
      loans
  ) 
group by 
  customer_id 
order by 
  total_loan desc;



-- Card Analysis

-- How many active and inactive cards exist?
SELECT 
    status, COUNT(*) AS Cards_Status
FROM
    cards
GROUP BY status;

-- What is the distribution of card types?
SELECT 
    type, COUNT(*) AS Card_types
FROM
    cards
GROUP BY type;

-- How many cards are associated with each account?
SELECT 
    a.id AS Account_Id,
    a.account_number,
    COUNT(c.id) AS Total_cards
FROM
    accounts a
        JOIN
    cards c ON a.id = c.account_id
GROUP BY a.id, a.account_number 
ORDER BY Total_cards DESC;

-- Merchant Analysis

-- Which merchant categories have the highest number of records?
SELECT 
    business_name, COUNT(*) AS Highest_No_Of_Records
FROM
    merchant_accounts
GROUP BY business_name
ORDER BY Highest_No_Of_Records DESC
LIMIT 10;

-- What is the distribution of merchant statuses?
SELECT 
    status, COUNT(*) AS Total_Number
FROM
    merchant_accounts
GROUP BY status;



