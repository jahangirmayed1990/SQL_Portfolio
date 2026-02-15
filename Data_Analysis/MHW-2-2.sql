---------module 2 Homework 2—
---1)Fetch all the data from the employee’s table. 
SELECT *
	FROM employees
---2)Fetch the top ten rows from the employee’s table. 
SELECT TOP(10)*
	FROM employees
---3)Fetch the Last name, job ID, and salary from the employee’s table. 
SELECT last_name,job_id,salary
	FROM employees
---4)Fetch the first two rows from the employee’s table
SELECT TOP(2)*
	FROM employees
---5)Fetch King's all information (column Last Name).
SELECT *
	FROM employees
		WHERE last_name='KING';
---6)Assign alias for Employee ID, Last Name, and salary columns, show different patterns. 
SELECT employee_id AS ID,last_name AS LAST, salary AS INCOME
	FROM employees
		
---7)Fetch Chen, Austin, and king’s employee id, last name, and salary from the employee’s table 
SELECT employee_id,last_name, salary 
	FROM employees
		WHERE last_name IN('KING','CHEN','AUSTIN');
---8)Fetch all the information between 100 to 105 from the employee’s table 
SELECT *
	FROM employees
		WHERE employee_id BETWEEN 100 AND 105 ;
---9)Fetch all the information using like operator(%) from employees table
	---a) Find only the people their first name is ‘John’
SELECT *
	FROM employees
		WHERE first_name='JOHN';
	---b) Find people their first name start with ‘Al’
SELECT *
	FROM employees
		WHERE first_name LIKE 'AL%';
	---c) Find people their first name end with ‘Al’
SELECT *
	FROM employees
		WHERE first_name LIKE '%AL';
---Fetch employee salary of more than 16000 dollars 
SELECT *
	FROM employees
		WHERE salary>16000;
---11(A)Fetch employee salary of 5000 and Less than 5000 dollars 
SELECT *
	FROM employees
		WHERE salary = 5000
		AND salary <5000;----NOT OK

SELECT *
	FROM employees
		WHERE salary <= 5000;

---11(B)Fetch employee salary of 5000 and Less than 5000 dollars 

select first_name,salary
     from employees 
           where salary<=5000 --49
		

---12) Fetch employee’s data where the employee’s salary is more than 8000 and less than 9000
SELECT  hire_date,salary
	FROM employees
		WHERE (salary > 8000 AND salary  <9000);
			 	
--- 13 Fetch employees from the table when salary will not show 8000  JAHANGIR ALAM
SELECT *
	FROM employees
		WHERE salary != 8000	
SELECT *
	FROM employees
		WHERE salary <> 8000 ---104

SELECT *
	FROM employees
		WHERE salary = 8000 ---3

---14 Fetch Unique Job id from the employee’s table
select distinct JOB_id
	from employees  ---19

---15 Fetch data from employees, show the using ‘and’ / ‘or ’ operators
SELECT *
	FROM employees
		where  salary >5000 AND( first_name like '%A%' OR last_name like'%B%'); ---41

SELECT *
	FROM employees
		where first_name like 
		'__l%' or last_name like'__a__';

---Fetch employee id and salary in ascending and descending order.
SELECT employee_id,salary
	FROM employees
		ORDER BY employee_id ASC,salary ASC;

SELECT employee_id,salary
	FROM employees
		ORDER BY employee_id desc,salary desc;

---Fetch the last two rows from the employee table

SELECT TOP(2)*--- by help
	FROM employees
	ORDER BY employee_id DESC;

---Fetch data, who get the commission at the employee’s table. 
SELECT *
	FROM employees
		WHERE commission_pct IS NOT NULL;
---Fetch data, who did not get the commission at the employee’s table. 
SELECT *
	FROM employees
		WHERE commission_pct IS NULL;
