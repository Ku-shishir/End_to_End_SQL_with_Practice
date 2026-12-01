use practics;
select * from employee;

-- 1. Display all records fromm the emploees table
select * from employee;

-- 2.Show only employee names and their departments.
select emp_name, department from employee;

-- 3.Show employees who work in the “IT” department.
select * from employee where department like 'IT';

-- 4.Show employees whose salary is more than 60,000.
select * from employee where salary > 60000;

-- 5.Show employees whose bonus is between 4000 and 8000.
select * from employee where bonus between 4000 and 8000;

-- 6.Show employees who are from “Delhi” or “Mumbai”.
select * from employee where location like 'Delhi' or location like 'Mumbai';

-- 7.Show employees whose name starts with ‘A’.
select * from employee where emp_name like 'a%';

-- 8.Show employees whose position is not “Developer”.
select * from employee where position <> 'Developer';

-- 9.Sort employees by salary in descending order.
select * from employee order by salary desc;

-- 10. Sort employees by department, then salary (highest first).
select * from employee order by department asc, salary desc;

-- 11.Find the total number of employees.
select count(*) as total from employee;

-- 12.Find the total salary of all employees.
select sum(salary) as total from employee;

-- 13.Find the average salary of employees.
select avg(salary) as total from employee;

-- 14.Find the maximum and minimum salary in the company.
select max(salary) as max_price, min(salary) as min_price from employee;

-- 15.Find how many unique departments exist.
select distinct department from employee;

-- 16.Find total salary per department.
select department, sum(salary) as total from employee group by department order by total desc;

-- 17.Find average bonus per department.
select department, avg(bonus) as avg_bonus from employee group by department;

-- 18.Find the number of employees per department.
select department, count(emp_name) as no_emp from employee group by department;

-- 19.Find the total salary per department and location.
select department,location, sum(salary) as total from employee group by department, location order by total desc;

-- 20.Show only departments where total salary > 200000.
select department from employee group by department having sum(salary) > 200000;

-- 21.Find total salary and average bonus per position.
select position, sum(salary) as total_salary, avg(bonus) as avg_bonus from employee group by position;

-- 22.Find departments having more than 3 employees.
select department, count(emp_name) as man from employee group by department having man > 3;

-- 23.Find average salary per department, sorted descending.
select department, avg(salary) as avg_salary from employee group by department order by avg_salary desc;

-- 24.Find employees who earn the maximum salary.
select * from employee where salary = (
select max(salary) as max_salary from employee);

-- 25. Find the second highest salary.
select max(salary) from employee where salary < (
select max(salary) from employee);

-- 26.Find employees who earn the second highest salary.
select * from employee where salary = (
select max(salary) from employee where salary < (
select max(salary) from employee));

-- 27.Find employees whose salary is above the average salary.
select * from employee where salary > (
select avg(salary) from employee);

-- 28.Find employees whose bonus is equal to the maximum bonus in the company.
select * from employee where bonus = (
select max(bonus) from employee);

-- 29.Find departments that have at least one employee earning more than 80,000.
select distinct department from employee where department in (
select department from employee where salary > 80000);

-- 30.Display each employee’s rank based on salary (highest = rank 1).
select *,rank() over (order by salary desc) as rank_salary from employee;

-- 31.Display dense rank of employees by salary.
select *,dense_rank() over (order by salary desc) as dense_rnk from employee;

-- 32.Show average salary per department using AVG() OVER(PARTITION BY department)
select *, avg(salary) over (partition by department) as dept_avg from employee;

-- 33.Find the 2nd highest salary using DENSE_RANK().
select * from (
select * ,dense_rank() over (order by salary desc) as 2nd_salary from employee) as t
where 2nd_salary = 2;

-- 34.Find duplicate salary values.
select salary,count(*) from employee group by salary having count(*) > 1;

-- 35.Show employees with same salary and department.
select * from employee where (department,salary) in (
select department,salary from employee group by department, salary having count(*) > 1);

-- 37.Find total pay (salary + bonus) per department
select department, sum(salary + bonus) as total from employee group by department;

-- 38.Find employee(s) who get the highest total pay (salary + bonus)
select emp_name,department,(salary + bonus) as total from employee
where (salary + bonus) = (
select max(salary + bonus) from employee);

-- 39.Show department and highest-paid employee in each department (using subquery)
select emp_name,department,salary from employee e1 where e1.salary = (
select max(salary) from employee e2 where e2.department = e1.department);

-- 40.Count how many employees earn more than 50,000 in each location.
select location,count(emp_name) from employee where salary > 50000 group by location;

-- second highest salary in every method ____________________
use practics;
select * from employee;

select emp_name,salary from employee order by salary desc limit 1 offset 1;

select emp_name,salary from employee order by salary desc limit 1,1;

select emp_name,salary from employee where salary = (
select max(salary) from employee where salary < (
select max(salary) from employee));

select emp_name,salary from (
select emp_name,salary, dense_rank() over (order by salary desc)
as rank_salary from employee) as t where rank_salary = 2;

select emp_name,salary from (
select emp_name,salary, row_number() over (order by salary desc) as row_num from employee) rownumber
where row_num = 2;

-- Deleting duplicate records _____________________
use practics;
create table if not exists students(
geek_id int primary key,
geek_name varchar(34),
geek_rank int,
geek_college varchar(56));
insert into students (geek_id, geek_name,geek_rank,geek_college) values
(101,'Rahul',2,'GATE'),
(102,'Suman',4,'GIT'),
(103,'Komal',1,'NIST'),
(104,'Alok',3,'SMIT'),
(105,'Aman',7,'BSNL'),
(106,'Deepak',6,'GIFT'),
(107,'Shishir',5,'BPUT'),
(108,'Kunal',5,'KIT');
select * from students;

set sql_safe_updates = 0;
start transaction;
update students set geek_rank = 1 where geek_college = 'GATE';
rollback;

-- Deleting duplicate records
/*start transaction;
delete from students where geek_id not in(
select * from (
select min(geek_id) from students group by geek_rank) as temp
);*/

-- Deleting duplicate records
start transaction;
delete from students where geek_id not in(
select * from(
select min(geek_id) from students group by geek_rank) as temp);

rollback;
select * from students;
truncate table students;

-- Add new column and some value in there.
use advance;

alter table employee add column level varchar(255);
set sql_safe_updates = 0;
update employee set level = (case
when salary > 70000 then 'High'
when salary > 50000 and salary < 70000 then 'Medium'
else 'Low'
end);

select * from employee;