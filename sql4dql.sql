SHOW DATABASES;
USE BANKINGDB;
SELECT * FROM Customers;
SELECT FIRSTNAME,LASTNAME,EMAIL,PHONE
FROM CUSTOMERS;
SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';


SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT * FROM ACCOUNTS
ORDER BY BALANCE DESC;

SELECT DISTINCT ACCOUNTTYPE FROM ACCOUNTS;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT * FROM TRANSACTIONS LIMIT 7 OFFSET 3;

SELECT * FROM CUSTOMERS WHERE PHONE IS NULL;

SELECT * FROM CUSTOMERS WHERE EMAIL IS NOT NULL;
use bankingdb;
SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

use bankingdb;
select ACCOUNTID,Balance,rank() over(order by balance desc) as balance_rank
from accounts;

select Transactionid,amount,sum(AMOUNT) OVER (ORDER BY Transactiondate) as runningtotal
from transactions;

select Transactionid,amount,avg(AMOUNT) OVER () as averagetransaction
from transactions;


use bankingdb;
SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

select *
FROM CUSTOMERS
WHERE EMAIL LIKE '%gmail%';

select *
FROM CUSTOMERS
WHERE EMAIL LIKE '%un';

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

select *
FROM CUSTOMERS
WHERE EMAIL LIKE '%yahoo%';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM transactions
WHERE transactionType IN ('Deposit', 'withdrawal');


select * from customers where customerID IN (101,102,105);

SELECT *
FROM Accounts
WHERE AccountType IN ('SALARY', 'Savings');

SELECT * FROM CUSTOMERS ORDER BY LASTNAME ASC;

SELECT * FROM ACCOUNTS ORDER BY BALANCE DESC;

SELECT * FROM TRANSACTIONS ORDER BY TRANSACTIONDATE DESC;

SELECT * FROM CUSTOMERS ORDER BY FIRSTNAME ASC;
SELECT * FROM ACCOUNTS ORDER BY ACCOUNTTYPE ASC;
SELECT * FROM TRANSACTIONS ORDER BY AMOUNT DESC;
SELECT * FROM CUSTOMERS ORDER BY DATEOFBIRTH ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT * FROM CUSTOMERS LIMIT 3;

SELECT * FROM TRANSACTIONS LIMIT 5 OFFSET 3;

SELECT * FROM TRANSACTIONS ORDER BY AMOUNT DESC LIMIT 3;
SELECT * FROM CUSTOMERS LIMIT 4;

SELECT * FROM ACCOUNTS WHERE ACCOUNTTYPE ='SAVINGS' ORDER BY BALANCE DESC;

SELECT * FROM CUSTOMERS WHERE FIRSTNAME LIKE 'S%' LIMIT 5;

SELECT * FROM TRANSACTIONS WHERE TRANSACTIONTYPE IN ('DEPOSITE','WITHDRAWAL') ORDER BY TRANSACTIONDATE DESC;

use bankingdb;
select LoanID,LoanAmount,Rank() over(order by LoanAmount DESC)
AS LOANRANK
FROM LOANS;
SHOW TABLES;

SELECT * FROM LOANS;
INSERT INTO LOANS(LOANID,LOANAMOUNT,INTRESTRATE,STARTDATE,ENDDATE)
VALUES
  (1001, 25000.00, 5.25, '2025-01-15', '2028-01-15'),
  (1002, 40000.00, 6.10, '2025-03-01', '2030-03-01'),
  (1003, 15000.00, 4.75, '2025-04-10', '2027-04-10'),
  (1004, 60000.00, 7.00, '2025-06-01', '2035-06-01'),
  (1005, 32000.00, 5.80, '2025-07-20', '2030-07-20'),
  (1006, 18500.00, 6.50, '2025-09-05', '2028-09-05'),
  (1007, 47500.00, 5.95, '2025-11-12', '2032-11-12');
  
  ALTER TABLE Loans
ADD COLUMN CustomerID INT;

SET SQL_SAFE_UPDATES = 0;
UPDATE Loans SET CustomerID = 101 WHERE LoanID = 1001;
UPDATE Loans SET CustomerID = 102 WHERE LoanID = 1002;
UPDATE Loans SET CustomerID = 103 WHERE LoanID = 1003;
UPDATE Loans SET CustomerID = 104 WHERE LoanID = 1004;
UPDATE Loans SET CustomerID = 105 WHERE LoanID = 1005;
UPDATE Loans SET CustomerID = 106 WHERE LoanID = 1006;
UPDATE Loans SET CustomerID = 107 WHERE LoanID = 1007;

ALTER TABLE Loans
ADD CONSTRAINT fk_customer
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

SELECT LoanID,CustomerID,LoanAmount,
RANK() OVER(ORDER BY LoanAmount DESC) AS LoanRank
FROM Loans;

Select
    LoanID,
    CustomerID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;


SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;







