use hr;
create view dept_salary_summary as
select department_id,
count(*) as employee_count,
sum(salary) as total_payroll,
avg(salary) as avg_salary
from employees
where department_id is not null
group by department_id;

select *
from dept_salary_summary;

-- use the view for salary benchmarking
select e.employee_id,
e.first_name,
e.salary,
d.avg_salary
from employees e
join dept_salary_summary d
on e.department_id=d.department_id
where e.salary > d.avg_salary;

-- identify departments with more than 20 employees

select e.employee_id,
e.first_name,
e.salary,
d.employee_count
from employees e
join dept_salary_summary d
on e.department_id =d.department_id
where employee_id>20;


use bankingdb;
create view high_balance_accounts as 
select ACCOUNTID,
ACCOUNTTYPE,
balance,
CUSTOMERID
from accounts
where balance >30000;
select* from accounts;
SELECT * FROM CUSTOMERS;
SELECT * FROM HIGH_BALANCE_ACCOUNTS;

CREATE OR REPLACE VIEW high_balance_accounts as 
select 
a.ACCOUNTID, a.ACCOUNTTYPE, a.balance, a.CUSTOMERID,
t.TRANSACTIONID,
t.TRANSACTIONDATE,
t.TRANSACTIONTYPE,
t.AMOUNT
FROM Accounts a 
inner join TRANSACTIONS t
ON a.ACCOUNTID = t.ACCOUNTID
WHERE a.balance>30000;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TRANSACTIONID,
    TRANSACTIONDATE,
    TRANSACTIONTYPE,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;
SELECT * FROM TRANSACTIONS;


-- COMMON TABLE EXPRESSION (CTE)
/*
ALLOWS YOU TO DIVIDE A COMPLEX SQL PROBLEM
INTO SMALLER , MANAGEABLE TASKS,
GIVE EACH TASK A NAME, AND USE THEIR RESULTS
TO SOLVE THE FINAL BUISNESS PROBLEM 
*/
-- SYNTAX
/*
WITH CTE_NAME AS 
(
SELECT COLUMN1,COLUMN 2
FROM TABLE_NAME
)

SELECT *
FROM CTE_NAME;
*/

/*
STEP 1: CALCULATE THE AVERAGE SALARY OF EACH DEPARTMENT.
STEP 2: COMPARE EVERY EMPLOYEE'S SALARY WITH THEIR DEPARTMENT'S AVG SALARY.
STEP 3: RETRIVE EMPLOYEES EARNING ABOVVE THEIR DEPARTMENT AVERAGE.
*/
-- APPROACH 1 - USING SUBQUERY :
SELECT e.EMPLOYEE_ID,
e.first_name,
e.salary,
e.department_id
from employees e
where e.salary>(
select avg (slaary)
from employees
where department_id = e.department_id
);

-- approach 2 -usind cte:
with dept_avg as 
(
select department_id,
avg(salary) as avg_salary
from employees
where department_id is not null
group by department_id
)
select e.employee_id,e.first_name,
e.salary,e.department_id,d.avg_salary
from employees e
join dept_avg d
on e.department_id=d.department_id
where e.salary > d.avg_salary;

-- multiple cte
/*
buiseness problem
the management wants to identify departments where:
-at least five employees are working
the department's average salary is higher
than the company's average salary
-the report should include department name,employeecount,total payroll
and average salary.
*/

-- cte 1= dept summary count,sum,average
-- cte 2 = company avg(salary)
with dept_summary as
(
select department_id,
count(*) as employee_count,
sum(salary) as total_payroll,
avg(salary) as avg_salary
from employees
where department_id is not null
group by department_id
),
company_summary as
( 
select avg(salary) as company_avg
from employees
)
select d.department_name,ds.employee_count,
ds.total_payroll,
round(ds.avg_salary,2) as dept_avg,
round(cs.company_avg,2) as company_avg
from dept_summary ds
join departments d
on ds.department_id=d.department_id
cross join company_summary cs
where ds.employee_count >=5
and ds.avg_salary > cs.company_avg;

-- use case 3 -> cte with windows functions

/*
busniess problem
the hr manager wats to identify the top three salry
rank in every department for compensation analyis

first , we calculate the salary rank of 
each employee within their department.
*/
with ranked_employees as 
(
select employee_id,first_name,
department_id,salary,
dense_rank() over (
partition by department_id
order by salary desc
) as salary_rank
from employees
where department_id is not null
)

select *
from ranked_employees
where salary_rank<=3
order by department_id , salary_rank;

/*
recursive cte
ceo asks
" i want to see the full reporting chain 
-every employee , how many levels deep
they are from me , and their path upto the top
*/
with recursive org_chart as (
-- anchor : the starting point - the person 
-- with no manager ( the president)
select employee_id , first_name,
last_name,manager_id,job_id,
1 as org_level,
cast(first_name as char(1000))
as reporting_chain
from employees
where manager_id is null

union all
-- recursive step : find employees whose
-- manager is already on the tray
-- mysql keeps re-sunning this against
-- the newest rows added , until nothing new is found
select e.employee_id,e.first_name,e.last_name,
e.manager_id,e.job_id,
oc.org_level +1,
concat(oc.reporting_chain,' -> ',
e.first_name)
from employees e
inner join org_chart oc
on e.manager_id = oc.employee_id

























































