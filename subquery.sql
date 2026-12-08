-- subquery:
/*
A SUBQUERY IS A QUERY INSIDE ANOTHER QUERY . IT IS USED WHEN YOU NEED THE RESULT OF ONE QUERY 
TO HELP WITH ANOTHER
*/
/*
(SELECT COL_NAME
FROM TABLE_NAME
WHERE COL_NAME CONDITION ) CONDITION STATEMENT
(SELECT COL_NAME FROM TABLE_NAME WHERE CONDITION)
*/

-- FETCH EMPLOYEES EARNING THE MAXIMUM SALARY:

USE HR;
SELECT * FROM EMPLOYEES;
select max(salary) as maximum  from employees;
select salary,first_name from employees order by salary desc limit 1;


select employee_id , first_name,department_id,salary from employees where salary=
(select max(salary) from employees);
/* SCALER OR SINGLE ROW SUBQUERY*/

-- FETCH EMPLOYEES WHO EARN MORE THAN AVG SALARY
select employee_id , first_name,department_id,salary from employees where salary>
(select avg(salary) from employees);

/* 1. scaler or single row subquery:
--returns exactly one row and one column
-- used with operators like: =,>,<,>=,<=
*/

/* in any all*/
-- multi row subquery:
-- returns multiple rows (but one column)
-- used with operators like : in , any,all
-- fetch employees who earn the same salary as department_id 50:
-- 1. what are the salary range of department_=50
-- 2. employees earning same salary as emp in department 50
select * from employees where department_id in (30,40,50);
select * from employees where salary in
(select salary from employees where department_id=50);

-- multi row subquery with ANY function
select first_name , last_name , salary from employees where salary >any
(select salary from employees where department_id=50);

-- multi row subquery with ALL function
select first_name , last_name , salary from employees where salary >all
(select salary from employees where department_id=50);

-- fetch department id works in city london
select department_id from departments where location_id =
(select location_id from locations where city ='london');

select first_name ,last_name, department_id 
from employees
where department_id in (
select department_id from departments 
where location_id = 
(select location_id from locations where city ='london'
));

-- EXISTS:
-- check if any employees exists in department_50
select first_name , last_name,salary
from employees
where exists ( select 1 from employees where department_id=50);

select first_name , last_name,salary
from employees
where not exists ( select 1 from employees where department_id=50);

-- CORRELATED SUBQUERY:
/*
a acorrelated subquery is a subquery that uses values from the outer query.
it depends on the outer query for its values.
 it is executed once for each row of the outer query.*/
 /*
 employees with salary greater than the average salary of their department*/
 
 select employee_id,first_name,last_name,salary,department_id
 from employees e1
 where salary> 
 (select avg(salary) as avg_sal
 from employees e2
 where e2.department_id=e1.department_id);
 
 /*
 the subquery calculates the average salary of each department 
 for each employee,it checks if the salary is greater than average salary of the department.
 */

use bankingdb;
SELECT AVG(Amount)
FROM Transactions;

SELECT * FROM Transactions WHERE Amount >
(SELECT AVG(Amount)FROM Transactions);

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance >
(
    SELECT AVG(Balance)
    FROM Accounts
)
ORDER BY Balance DESC;

select* from accounts;

select accountid,accounttype,balance,customerid from accounts where accountid in
( select accountid from transactions where transactiontype ='deposit');

select accountid , accounttype,balance,customerid from accounts where balance =
(select max(balance) from accounts);



