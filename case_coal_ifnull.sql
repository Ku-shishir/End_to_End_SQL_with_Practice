-- case statement ____________________
use class;
select * from tips;
select * from sale;
select * from olympic;

select category, revenue,
case
when revenue > 8000 then 'Good quality'
when revenue > 6000 and revenue < 8000 then 'Midum quality'
when revenue > 4000 and revenue < 6000 then 'Bad quality'
else 'Very bad'
end as product_quality from sale;

select `units sold`, `units returned`,
case `units returned`
when 0 then 'zero'
when 1 then 'one'
when 2 then 'two'
when 3 then 'three'
when 4 then 'four'
when 5 then 'five'
when 6 then 'six'
when 7 then 'seven'
else 'eight'
end as string_number from sale;

use advance;
select * from employee;
select *,
case
when salary > 70000 then 'High'
when salary > 50000 and salary < 70000 then 'Medium'
else 'Bad'
end as label from employee;

alter table employee add column level varchar(255);
set sql_safe_updates = 0;
update employee set level = (case
when salary > 70000 then 'High'
when salary > 50000 and salary < 70000 then 'Medium'
else 'Low'
end);

-- coalesce statement ____________________
use coalnull;
create table employee(
emp_id int primary key,
emp_name varchar(255),
department varchar(255),
salary int,
mobile int,
home_phone int);
insert into employee(emp_id,emp_name,department,salary,mobile,home_phone) values
(101,'suman','IT',60000,695824,NULL),
(102,'rahul',NULL,40000,565824,365924),
(103,'kesab','HR',NULL,695784,36904),
(104,'karan','IT',50000,NULL,345924),
(105,'akash','HR',56000,695824,345924),
(106,'raj',NULL,90000,NULL,NULL),
(107,'kunal','HR',NULL,634824,905924);
select * from employee;
select emp_name, coalesce(department, 'Not Assigned') as department from employee;
select *, coalesce(salary, 0) as salary from employee;
select emp_name, coalesce(mobile,home_phone,'No phone') as contact from employee;
select coalesce(NULL,NULL,100,200);

-- nullif _______________________
create table user(
emp_id int primary key,
emp_name varchar(255),
dept varchar(255),
bonus int,
salary int,
days int,
city varchar(25));
insert into user(emp_id,emp_name,dept,bonus,salary,days,city) values
(101,'ankit','HR',5300,78000,32,'unknown'),
(102,'komal','HR',4000,67000,0,'delhi'),
(103,'suraj','NA',8200,30900,21,'kolkata'),
(104,'mukesh','IT',0,50000,25,'unknown'),
(105,'rahul','HR',4000,30000,0,'bengaluru'),
(106,'mohan','NA',8300,45000,31,'chennai'),
(107,'deepak','IT',0,90000,0,'unknown');
select * from user;
select emp_name, nullif(bonus,0) as bonus from user;
select emp_name, nullif(dept,'NA') as dept from user;
select emp_name, salary/nullif(days,0) as per_days from user;
select emp_name, nullif(city,'unknown') as city from user;


