use hr;
select * from regions;
select distinct job_id 
from employees;
select jobs from employees where job_id ;
select employee_id,first_name,department_id from employees where department_id=60 ;
select country_name,region_id from countries where region_id=3;
select first_name,last_name,salary from employees where salary>=10000;
select * from employees where last_name like 'k%';
select first_name, hire_date from employees where hire_date between '1995-01-01' and '1997-12-31';
SELECT LOCATION_ID,CITY FROM LOCATIONS WHERE STATE_PROVINCE IS NULL;
SELECT * FROM LOCATIONS;
SELECT * FROM EMPLOYEES;
SELECT FIRST_NAME,SALARY,JOB_ID FROM EMPLOYEES WHERE JOB_ID IN ('IT_PROG',' SA_REP');
SELECT FIRST_NAME,SALARY FROM EMPLOYEES order by SALARY DESC;
SELECT COUNT(EMPLOYEE_ID) FROM EMPLOYEES;
SELECT avg(SALARY) FROM EMPLOYEES;
SELECT max(SALARY) FROM EMPLOYEES;
SELECT min(SALARY) FROM EMPLOYEES;
SELECT sum(SALARY)FROM EMPLOYEES WHERE DEPARTMENT_ID=50;
SELECT COUNT(*),DEPARTMENT_ID FROM EMPLOYEES GROUP BY DEPARTMENT_ID;
SELECT avg(SALARY),JOB_ID FROM EMPLOYEES group by JOB_ID HAVING AVG(SALARY) >8000;
SELECT concat(FIRST_NAME,' ',LAST_NAME) AS FULL_NAME FROM EMPLOYEES;
SELECT * FROM EMPLOYEES LIMIT 5;
SELECT count(*) FROM EMPLOYEES WHERE COMMISSION_PCT IS NOT NULL;


