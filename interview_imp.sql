create database if not exists interview;
use interview;

create table employees(
emp_id int primary key,
name varchar(50),
dept_id int,
salary decimal(10,2)
);
insert into employees(emp_id, name, dept_id, salary) values
(1, 'Amit',    101, 60000),
(2, 'Rahul',   101, 75000),
(3, 'Priya',   101, 75000),
(4, 'Sneha',   101, 50000),
(5, 'Rohit',   102, 90000),
(6, 'Neha',    102, 85000),
(7, 'Karan',   102, 85000),
(8, 'Pooja',   102, 60000),
(9, 'Vikas',   103, 95000),
(10, 'Anjali', 103, 70000),
(11, 'Suman',  103, 65000),
(12, 'Arjun',  103, 95000);
select * from employees;
------------------------------------------------------------------------
create table orders(
order_id int primary key,
customer_id int,
product_id int,
order_date date,
amount decimal(10,2));
insert into orders(order_id, customer_id, product_id, order_date, amount) values
(1,  101, 1, '2026-01-01', 500),
(2,  102, 2, '2026-01-02', 800),
(3,  101, 3, '2026-01-03', 300),
(4,  103, 1, '2026-01-04', 700),
(5,  102, 2, '2026-01-05', 400),
(6,  101, 1, '2026-01-06', 900),
(7,  103, 3, '2026-01-07', 600),
(8,  102, 1, '2026-01-08', 500),
(9,  101, 2, '2026-01-09', 1000),
(10, 103, 2, '2026-01-10', 750),
(11, 102, 3, '2026-01-11', 450),
(12, 101, 1, '2026-01-12', 650);
select * from orders;
------------------------------------------------------------------------
create table if not exists scores(
student_id int primary key,
score int);
insert into scores(student_id, score) values
(1, 45),
(2, 55),
(3, 60),
(4, 60),
(5, 70),
(6, 75),
(7, 80),
(8, 85),
(9, 90),
(10, 95);
select * from scores;
------------------------------------------------------------------------
create table logins(
login_id int primary key,
user_id int,
login_date date);
insert into logins(login_id,user_id,login_date) values
(1,  101, '2026-01-01'),
(2,  101, '2026-01-05'),
(3,  101, '2026-01-10'),
(4,  102, '2026-01-02'),
(5,  102, '2026-01-07'),
(6,  102, '2026-01-15'),
(7,  103, '2026-01-03'),
(8,  103, '2026-01-04'),
(9,  103, '2026-01-12');
select * from logins;
------------------------------------------------------------------------
-- Q1. Find Second Highest Salary ? (using window function)
select * from employees;
select * from(
select *, dense_rank() over (order by salary desc) as rnk from employees) as temp
where rnk = 1;

select distinct salary from(
select *, dense_rank() over (order by salary desc) as rnk from employees) as temp
where rnk = 2;

-- Q2. Find Nth Highest Salary ?
select * from employees;
set @n = 3;    -- In MySQL, @ is used to create a user-defined session variable.
select distinct salary from (
select salary, dense_rank() over (order by salary desc) as rnk from employees) as t
where rnk = @n;

-- Q3. Running Total of Sales by Date ?
select * from orders;
select order_date, amount, sum(amount) over (order by order_date) as running_total from orders;

-- Q4. Moving Average of Last 3 Orders Per Customer ?
select * from orders;
select customer_id, order_date, amount, avg(amount) over (partition by customer_id order by order_date rows between 2 preceding and current row) as mov_avg
from orders;
-- "rows between 2 preceding and current row" means "Previous 2 rows" + "Current row" = "Last 3 orders"

-- Q5. Rank Employees by Salary Within Department ?
select * from employees;
select dept_id,name, salary, rank() over (partition by dept_id order by salary desc) as rnk from employees;

-- Q6. Employees Earning Above Their Department Average ?
select * from employees;
select * from (
select name,dept_id,salary,avg(salary) over (partition by dept_id) as dept_avg from employees) as t where salary > dept_avg;

select e.name, e.dept_id, e.salary from employees e where e.salary > (
select avg(e2.salary) from employees e2 where e2.dept_id = e.dept_id);

