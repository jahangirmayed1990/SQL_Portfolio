/* 
    1) Create five tables such as regions, Jobs, countries, Job_history, Locations
    2) Execute each table see them separately and check they are running 
    3) Create a Relationship between the tables.

*/


Select * from regions
Select * from Jobs
Select * from countries
Select * from Job_history
Select * from Locations


CREATE TABLE regions
   ( region_id int Primary key
   CONSTRAINT region_id_nn NOT NULL 
   , region_name VARCHAR(25) 
   );
----------------insert data into the REGIONS table

INSERT INTO regions VALUES ( 1, 'Europe' );
INSERT INTO regions VALUES ( 2, 'Americas');
INSERT INTO regions VALUES ( 3, 'Asia');
INSERT INTO regions VALUES ( 4, 'Middle East and Africa');
-------------------------------------------
CREATE TABLE job_history
   ( employee_id int 
   , start_date DATE
   , end_date DATE
   , job_id VARCHAR(10)
   , department_id int
   ) ;
--------insert data into the JOB_HISTORY table
       
INSERT INTO job_history VALUES (102, '13-JAN-1993', '24-JUL-1998', 'IT_PROG', 60);
INSERT INTO job_history VALUES (101, '21-SEP-1989', '27-OCT-1993', 'AC_ACCOUNT', 110);
INSERT INTO job_history VALUES (101, '28-OCT-1993', '15-MAR-1997', 'AC_MGR', 110);
INSERT INTO job_history VALUES (201, '17-FEB-1996','19-DEC-1999', 'MK_REP', 20);
INSERT INTO job_history VALUES (114, '24-MAR-1998', '31-DEC-1999', 'ST_CLERK', 50);
INSERT INTO job_history VALUES (122, '01-JAN-1999', '31-DEC-1999', 'ST_CLERK', 50);
INSERT INTO job_history VALUES (200, '17-SEP-1987', '17-JUN-1993', 'AD_ASST', 90);
INSERT INTO job_history VALUES (176,'24-MAR-1998', '31-DEC-1998', 'SA_REP', 80);
INSERT INTO job_history VALUES (176, '01-JAN-1999', '31-DEC-1999', 'SA_MAN', 80);
INSERT INTO job_history VALUES (200, '01-JUL-1994', '31-DEC-1998', 'AC_ACCOUNT', 90);
---------------------------------------------------------------



   CREATE TABLE jobs
   ( job_id varchar(10) Primary key
   , job_title VARCHAR(35) NOT NULL
   , min_salary money
   , max_salary money
   ) ;
---------------------------insert data into the JOBS table
INSERT INTO jobs VALUES ( 'AD_PRES', 'President', 20000, 40000);
INSERT INTO jobs VALUES ( 'AD_VP', 'Administration Vice President', 15000, 30000);
INSERT INTO jobs VALUES ( 'AD_ASST', 'Administration Assistant', 3000, 6000);
INSERT INTO jobs VALUES ( 'FI_MGR', 'Finance Manager', 8200, 16000);
INSERT INTO jobs VALUES ( 'FI_ACCOUNT', 'Accountant', 4200, 9000);
INSERT INTO jobs VALUES ( 'AC_MGR', 'Accounting Manager', 8200, 16000);
INSERT INTO jobs VALUES ( 'AC_ACCOUNT', 'Public Accountant', 4200, 9000);
INSERT INTO jobs VALUES ( 'SA_MAN', 'Sales Manager', 10000, 20000);
INSERT INTO jobs VALUES ( 'SA_REP', 'Sales Representative', 6000, 12000);
INSERT INTO jobs VALUES ( 'PU_MAN', 'Purchasing Manager', 8000, 15000);
INSERT INTO jobs VALUES ( 'PU_CLERK', 'Purchasing Clerk', 2500, 5500);
INSERT INTO jobs VALUES ( 'ST_MAN', 'Stock Manager', 5500, 8500);
INSERT INTO jobs VALUES ( 'ST_CLERK', 'Stock Clerk', 2000, 5000);
INSERT INTO jobs VALUES ( 'SH_CLERK', 'Shipping Clerk', 2500, 5500);
INSERT INTO jobs VALUES ( 'IT_PROG', 'Programmer', 4000, 10000);
INSERT INTO jobs VALUES ( 'MK_MAN', 'Marketing Manager', 9000, 15000);
INSERT INTO jobs VALUES ( 'MK_REP', 'Marketing Representative', 4000, 9000);
INSERT INTO jobs VALUES ( 'HR_REP', 'Human Resources Representative', 4000, 9000);
INSERT INTO jobs VALUES ( 'PR_REP', 'Public Relations Representative', 4500, 10500);

---------------------------------------------------------------
   CREATE TABLE locations
   ( location_id int primary key
   , street_address VARCHAR(40)
   , postal_code VARCHAR(12)
   , city VARCHAR(30) NOT NULL
   , state_province VARCHAR(25)
   , country_id CHAR(2)
   ) ;

   ----insert data into the LOCATIONS table       
INSERT INTO locations VALUES ( 1000 , '1297 Via Cola di Rie', '00989', 'Roma', NULL, 'IT');
INSERT INTO locations VALUES ( 1100 , '93091 Calle della Testa', '10934', 'Venice', NULL, 'IT');
INSERT INTO locations VALUES ( 1200 , '2017 Shinjuku-ku', '1689', 'Tokyo', 'Tokyo Prefecture', 'JP');
INSERT INTO locations VALUES ( 1300 , '9450 Kamiya-cho', '6823', 'Hiroshima', NULL, 'JP');
INSERT INTO locations VALUES ( 1400 , '2014 Jabberwocky Rd', '26192', 'Southlake', 'Texas', 'US');
INSERT INTO locations VALUES ( 1500 , '2011 Interiors Blvd', '99236', 'South San Francisco', 'California', 'US');
INSERT INTO locations VALUES ( 1600 , '2007 Zagora St', '50090', 'South Brunswick', 'New Jersey', 'US');
INSERT INTO locations VALUES ( 1700 , '2004 Charade Rd', '98199', 'Seattle', 'Washington', 'US');
INSERT INTO locations VALUES ( 1800 , '147 Spadina Ave', 'M5V 2L7', 'Toronto', 'Ontario', 'CA');
INSERT INTO locations VALUES ( 1900 , '6092 Boxwood St', 'YSW 9T2', 'Whitehorse', 'Yukon', 'CA');
INSERT INTO locations VALUES ( 2000 , '40-5-12 Laogianggen', '190518', 'Beijing', NULL, 'CN');
INSERT INTO locations VALUES ( 2100 , '1298 Vileparle (E)', '490231', 'Bombay', 'Maharashtra', 'IN');
INSERT INTO locations VALUES ( 2200 , '12-98 Victoria Street', '2901', 'Sydney', 'New South Wales', 'AU');
INSERT INTO locations VALUES ( 2300 , '198 Clementi North', '540198', 'Singapore', NULL, 'SG');
INSERT INTO locations VALUES ( 2400 , '8204 Arthur St', NULL, 'London', NULL, 'UK');
INSERT INTO locations VALUES ( 2500 , 'Magdalen Centre, The Oxford Science Park', 'OX9 9ZB', 'Oxford', 'Oxford', 'UK');
INSERT INTO locations VALUES ( 2600 , '9702 Chester Road', '09629850293', 'Stretford', 'Manchester', 'UK');
INSERT INTO locations VALUES ( 2700 , 'Schwanthalerstr. 7031', '80925', 'Munich', 'Bavaria', 'DE');
INSERT INTO locations VALUES ( 2800 , 'Rua Frei Caneca 1360 ', '01307-002', 'Sao Paulo', 'Sao Paulo', 'BR');
INSERT INTO locations VALUES ( 2900 , '20 Rue des Corps-Saints', '1730', 'Geneva', 'Geneve', 'CH');
INSERT INTO locations VALUES ( 3000 , 'Murtenstrasse 921', '3095', 'Bern', 'BE', 'CH');
INSERT INTO locations VALUES ( 3100 , 'Pieter Breughelstraat 837', '3029SK', 'Utrecht', 'Utrecht', 'NL');
INSERT INTO locations VALUES ( 3200 , 'Mariano Escobedo 9991', '11932', 'Mexico City', 'Distrito Federal,', 'MX');
       
--------------------------------------------------------------
   CREATE TABLE countries 
   ( country_id CHAR(2) Primary key 
   , country_name VARCHAR(40) 
   , region_id int
   ) 

  ----- insert data into the COUNTRIES table
INSERT INTO countries VALUES ( 'IT', 'Italy', 1 );
INSERT INTO countries VALUES ( 'JP', 'Japan', 3 );
INSERT INTO countries VALUES ( 'US', 'United States of America', 2 );
INSERT INTO countries VALUES ( 'CA', 'Canada', 2 );
INSERT INTO countries VALUES ( 'CN', 'China', 3 );
INSERT INTO countries VALUES ( 'IN', 'India', 3 );
INSERT INTO countries VALUES ( 'AU', 'Australia', 3 );
INSERT INTO countries VALUES ( 'ZW', 'Zimbabwe', 4 );
INSERT INTO countries VALUES ( 'SG', 'Singapore', 3 );
INSERT INTO countries VALUES ( 'UK', 'United Kingdom', 1 );
INSERT INTO countries VALUES ( 'FR', 'France', 1 );
INSERT INTO countries VALUES ( 'DE', 'Germany', 1 );
INSERT INTO countries VALUES ( 'ZM', 'Zambia', 4 );
INSERT INTO countries VALUES ( 'EG', 'Egypt', 4 );
INSERT INTO countries VALUES ( 'BR', 'Brazil', 2 );
INSERT INTO countries VALUES ( 'CH', 'Switzerland', 1 );
INSERT INTO countries VALUES ( 'NL', 'Netherlands', 1 );
INSERT INTO countries VALUES ( 'MX', 'Mexico', 2 );
INSERT INTO countries VALUES ( 'KW', 'Kuwait', 4  );
INSERT INTO countries VALUES ( 'IL', 'Israel', 4 );
INSERT INTO countries VALUES ( 'DK', 'Denmark', 1 );
INSERT INTO countries VALUES ( 'HK', 'HongKong', 3 );
INSERT INTO countries VALUES ( 'NG', 'Nigeria', 4 );
INSERT INTO countries VALUES ( 'AR', 'Argentina', 2 );
INSERT INTO countries VALUES ( 'BE' , 'Belgium', 1 );



Select 
	em.Manager_id,
	d.department_name,
	em.Salary,
	em.Hire_date,
	em.commission_pct,
	l.city as country,
	l.postal_code,
	c.country_name,
	r.region_name,
	j.min_salary,
	j.Max_salary,
	j.job_title,
	jh.Start_date,
	jh.End_date
from employees em
Right join [dbo].[departments] d  on em.department_id=d.department_id
Right join [dbo].[job_history] jh on d.department_id=jh.department_id
Right join [dbo].[jobs]        j  on jh.job_id=j.job_id
Right join [dbo].[locations]   l  on d.location_id=l.location_id
Right join [dbo].[countries]   c  on l.country_id=c.country_id
Right join [dbo].[regions]     r  on c.region_id=r.region_id





Select 
	last_name
	, salary
	, department_name
	, job_title
	, End_date
	, city
	, country_name
	, Region_name
from employees e
left join departments d on e.department_id=d.department_id
left join job_history jh on d.department_id=jh.department_id
left join locations l on d.location_id=l.location_id
left join countries c on l.country_id=c.country_id
left join regions r on c.region_id=r.region_id
left join jobs j on jh.job_id=j.job_id ---191 rows



select employee_id, first_name, salary, department_name, city, country_name
from employees as e
left join departments as d on e.department_id=d.department_id
left join locations as l on d.location_id=l.location_id
left join countries as c on l.country_id=c.country_id


select*from employees
select*from departments


--1) Fetch first_name, last_name, and their department name and location. 

select first_name, last_name, department_name, location_id as location from employees e
join departments d on e.department_id=d.department_id ---106 rows


--2) Write a query and display the Employee's info who does not have department_name.

select employee_id, (first_name +' '+last_name) as employee_info, department_name from employees e
right join departments d on e.department_id=d.department_id
where department_name is null --1 Rows

--3) Display those departments’ names that have not yet been allocated for the employees.
SELECT 
    d.department_id,
    d.department_name
FROM 
    departments d
LEFT JOIN employees e ON d.department_id = e.department_id
WHERE 
    e.employee_id IS NULL;--16 rows


--4) Write a query and display the Employee who does not have department_name.  
--and, those departments’ names have not yet been allocated for the employees.
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM 
    employees e
FULL OUTER JOIN departments d 
    ON e.department_id = d.department_id
WHERE 
    e.employee_id IS NULL OR d.department_name IS NULL;---17 rows



select*from employees
select*from departments
select*from [dbo].[jobs]
select*from [dbo].[job_history]
select*from[dbo].[regions]
select*from[dbo].[countries]



/*Write a query displaying the First Name, Last Name, and their regions from 
  HR schema Database, Show only those people living in America, converted
  first name in upper case and last name in lower case*/

select e.first_name,e.last_name,upper(first_name) as conv_first
,LOWER(last_name) AS conv_last,e.employee_id,r.region_name from employees e
left join departments d on e.department_id=d.department_id
left join locations l on d.location_id=l.location_id
left join countries c on l.country_id=c.country_id
left join regions r on c.region_id=r.region_id
where region_name ='Americas'


--Display the country name, city, and number of departments where the department 
--     has more than 5 employees.
select c.country_name,l.city,d.department_name,COUNT(d.department_name) as Num_departments from employees e
left join departments d on e.department_id=d.department_id
left join locations l on d.location_id=l.location_id
left join countries c on l.country_id=c.country_id
group by c.country_name,l.city,d.department_name
having COUNT(d.department_name)>5   --4 rows which are more than 5 employees


--Find out the number of employee's duplicate last names who are living in 
--     Europe
select e.last_name,count(e.last_name) AS duplicate_last_name,r.region_name from employees e
left join departments d on e.department_id=d.department_id
left join locations l on d.location_id=l.location_id
left join countries c on l.country_id=c.country_id
left join regions r on c.region_id=r.region_id
where r.region_name='Europe'
group by r.region_name,e.last_name
having count(last_name)>1   --2 rows


--Fetch those employees who are join after 1998 and living in the United Kingdom
select e.employee_id,(first_name +','+last_name) as employee_name,c.country_name,e.hire_date from employees e
left join departments d on e.department_id=d.department_id
left join locations l on d.location_id=l.location_id
left join countries c on l.country_id=c.country_id
where e.hire_date>'1998-12-31' and c.country_name='united kingdom';

--Fetch those employees whose employment was between 1997 to 1999
select employee_id,(first_name+','+last_name) as employee_name,hire_date from employees
where year(hire_date) between '1997' and '1999';--69 rows

or,
select employee_id,(first_name+','+last_name) as employee_name,hire_date from employees
where hire_date between '1997-01-01' and '1999-12-31';---69 rows



--Module-3(Home work-07)

--1)	Create a “People ” table and insert data from the “View table in SQL Server’s” 
	--Slide, Create a view from the “People” table 
	--Show updating the people table view table also gets updated. 
	
	Create table people
  ( 
     Id  int,
     Name varchar(20),
     salary money,
     Gender char(1)
);

Create view V_people
As
Select * from people;

select*from people;
insert into people values (1, 'john', 20000, 'M')
insert into people values (2, 'Don', 50000, 'M')
insert into people values (3, 'Sara', 80000, 'F')
insert into people values (4, 'Mike', 20000, 'M')
insert into people values (5, 'Mohammed', 50000, 'M')
insert into people values (6, 'Mishell', 80000, 'F')


--2)	Create  a view  “SumSalaryView” by aggregating salaries from employees’ table
	-- by department Name (use employees  and departments tables from HR Schema)
	create view SumSalaryView
	As
	Select SUM(e.salary)as salary,d.department_name,d.department_id from [dbo].[employees] e
	left join [dbo].[departments] d on d.department_id=e.department_id
	Group by 
	d.department_name,
	d.department_id;
	select *from SumSalaryView
	
--3)	Create  a view “SumSalaryCountryView”  by aggregating salaries from employees
	 --table by Countries (use employees  and countries tables from HR Schema)
	create view SumSalaryCountryView
	As
	Select SUM(e.salary)as salary,C.country_name,d.department_id from [dbo].[employees] e
	left join [dbo].[departments] d on d.department_id=e.department_id
	left join [dbo].[locations] l on d.location_id=l.location_id
	left join [dbo].[countries] c on l.country_id=C.country_id
	Group by 
	c.country_name,
	d.department_id;
	select *from SumSalaryCountryView
--4)	Create a duplicate dup_emp (name “dup_emp”) table, from the employee table in 
	--the HR Schema database.
SELECT * INTO dup_emp
FROM [dbo].[employees];

Select*from dup_emp;



alter table employees
add foreign key ( job_id)references Jobs (job_id)
-------------------------------
alter table departments add foreign key(Location_id) references locations (location_id)
---------------
alter table countries add foreign key (region_id) references regions (region_id)
-----------------
alter table locations add foreign key (country_id) references countries (country_id)
------------------------
alter table Job_History add foreign key (job_id) references jobs (job_id)
------------------------
alter table job_history add foreign key (department_id) references departments (department_id)





--Module-3
--Function Row_Number(), Rank(), Dense_Rank()
--Use drive table  or Subqueries

Use HR_Schema
---ROW NUMBER-----------------------------
SELECT 
     employee_id,
    last_name,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum
FROM 
    Employees;
    
---RANK-----------------------------
SELECT 
     employee_id,
    last_name,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum,
	RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM 
    Employees;

----DENSE_RANK
	SELECT 
    employee_id,
    first_name,
    last_name,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS SalaryDenseRank
FROM 
    Employees;

------partition by-------------
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.department_name,
    ROW_NUMBER() OVER (PARTITION BY d.department_name ORDER BY e.salary DESC) AS RowNum,
    RANK() OVER (PARTITION BY d.department_name ORDER BY e.salary DESC) AS SalaryRank,
    DENSE_RANK() OVER (PARTITION BY d.department_name ORDER BY e.salary DESC) AS SalaryDenseRank
FROM 
    Employees e
JOIN
    Departments d ON e.department_id = d.department_id;

---partition by(with department name & region name)this is also called windows function--
select e.employee_id,
    e.first_name,
    e.last_name,
    e.salary,
	r.region_name,
	d.department_name,
	ROW_NUMBER() OVER(PARTITION BY r.region_name,d.department_name order by e.salary DESC) As Row_num,
	Rank()OVER(PARTITION BY r.region_name,d.department_name order by e.salary DESC)As Rank_num,
	Dense_Rank() OVER(PARTITION BY r.region_name,d.department_name order by e.salary DESC)As Dense_num
	from [dbo].[employees] e
	join [dbo].[departments] d on e.department_id=d.department_id
	join [dbo].[locations] l on d.location_id=l.location_id
	join [dbo].[countries] c on l.country_id=c.country_id
	join [dbo].[regions] r on c.region_id=r.region_id;


	------partition by(with Job_title)-------------
	Select e.employee_id,
		   (e.first_name +',' + e.last_name)as full_name,
		   e.salary,
		   d.department_name,
		   j.job_title,
Row_Number()over(partition by j.job_title order by e.salary ASC) as row_num,
Rank() over(partition by j.job_title order by e.salary ASC) as SAL_rank,
Dense_Rank()over(partition by j.job_title order by e.salary ASC)as Dense_sal
from employees e
join [dbo].[departments] d on e.department_id=d.department_id
join [dbo].[job_history] jh on d.department_id=jh.department_id
join [dbo].[jobs] j on jh.job_id=j.job_id;


