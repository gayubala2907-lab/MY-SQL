use bankingdb;
select * from customers;
select FIRSTNAME,upper(FIRSTNAME) AS UPPERCASENAME
FROM CUSTOMERS;

select FIRSTNAME,lower(FIRSTNAME) AS LOWERCASENAME
FROM CUSTOMERS;

SELECT FIRSTNAME, length(FIRSTNAME) AS NAMELENGTH
FROM CUSTOMERS;

SELECT FIRSTNAME, left(FIRSTNAME,3) AS INITIALS
FROM CUSTOMERS;

SELECT concat(FIRSTNAME,'-',LASTNAME) AS FULLNAME
FROM CUSTOMERS;

SELECT * FROM CUSTOMERS;
SELECT curdate();

SELECT now();

SELECT CUSTOMERID, year(DATEOFBIRTH) AS BIRTHYEAR
FROM CUSTOMERS;

SELECT CUSTOMERID, month(DATEOFBIRTH) AS BIRTHMONTH
FROM CUSTOMERS;

SELECT CUSTOMERID, datediff(CURDATE(), DATEOFBIRTH) AS DAYS
FROM CUSTOMERS;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;




