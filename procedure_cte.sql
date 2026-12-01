-- stored procedure _____________________
use store_cte;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    marks INT
);
INSERT INTO students VALUES
(1, 'Amit', 85),
(2, 'Rahul', 70),
(3, 'Priya', 92),
(4, 'Neha', 65),
(5, 'Rohan', 78);
select * from students;

-- 1. create procedure _______________________
delimiter $$
create procedure ShowStudents()
begin
select * from students;
end $$
delimiter ;
call ShowStudents();
drop procedure ShowStudents;    --  drop procedure

show procedure status where Db = 'store_cte';    -- show procedure in

-- 2. stored procedure with in parameter
delimiter $$
create procedure GetStudent(in sid int)
begin
select * from students where student_id = sid;
end $$
delimiter ;
call GetStudent(3);

-- 3.stored procedure with out parameter
delimiter $$
create procedure CountStudents(out total int)
begin
select count(*) into total from students;
end $$
delimiter ;
call CountStudents(@total);
select @total;

-- 4. Stored Procedure with INOUT Parameter
delimiter $$
create procedure AddBonus(inout marks int)
begin
set marks = marks + 10;
end $$
delimiter ;
set @marks = 75;
call AddBonus(@marks);
select @marks;

-- 5. Stored Procedure with IF Condition
delimiter $$
create procedure CheckResult(in sid int)
begin
    declare score int;
    
    select marks into score from students where student_id = sid;
    
    if score >= 40 then
        select 'PASS' as result;
	else
        select 'FAIL' as result;
	end if;
end $$
delimiter ;
call CheckResult(2);
select * from students;

-- 6. stored procedure with update
set sql_safe_updates = 0;
delimiter $$
create procedure IncreaseMarks()
begin
update students set marks = marks + 5;
end $$
delimiter ;
call IncreaseMarks();
select * from students;

-- 7.  get employee by department
use advance;
select * from department;
select * from employee;
select * from project;

delimiter $$
create procedure GetEmployeeDept(in p_dept_id int)
begin
select * from department where dept_id = p_dept_id;
end $$
delimiter ;
call GetEmployeeDept(2);

-- 8. add new employee
delimiter $$
create procedure addEmployeeRecord(
in p_id int,
in p_name varchar(255),
in p_salary decimal(10,2),
in p_dept int)
begin 
insert into employee (emp_id, emp_name, salary, dept_id)
values(p_id,p_name,p_salary,p_dept);
end $$
delimiter ;
call addEmployeeRecord(201,'Anita', 72000,2);
select * from employee;

-- 9. increase salary
delimiter $$
create procedure increaseSalalry(
in p_id int,
in p_salary int)
begin
update employee set salary = salary + p_salary where emp_id = p_id;
end $$
delimiter ;
call increaseSalary(101,1);
select * from employee;

-- 10. Get employee details with department name
delimiter $$
create procedure EmployeeWithDept(in p_id int)
begin
select e.emp_id,e.emp_name,e.salary,d.dept_name,d.location from employee e
join department d on e.dept_id = d.dept_id
where e.emp_id = p_id;
end $$
delimiter ;
call EmployeeWithDept(102);
drop procedure EmployeeWithDept;
select * from employee;

-- 11. Stored Procedure With OUT Parameter (Return Total Employees in Dept)
delimiter $$
create procedure countEmployeeInDept(
in p_dept_id int,
out total_emp int
)
begin
select count(*) into total_emp
from employee where dept_id = p_dept_id;
end $$
delimiter ;
call countEmployeesInDept(2);
select @output;

-- 12. delete employee by id
delimiter $$
create procedure deleteEmp(in p_id int)
begin
delete from employee where emp_id = p_id;
end $$
delimiter ;
call deleteEmp(201);
select * from employee;

-- 13. Stored Procedure for SEARCH (Find Employee by Name)
delimiter $$
create procedure searchEmp(in p_name varchar(34))
begin
select * from employee where emp_name like concat('%',p_name,'%');
end $$
delimiter ;
call searchEmp('ne');

-- common table expression(CTE) ____________________
-- syntax 
/*with cte_name (column1, column2, ....)
as (
-- sql query (select statement)
)
select columns from cte_name where condition;*/

use store_cte;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    manager_id INT
);
INSERT INTO employees VALUES
(1, 'Amit', 'HR', 40000, NULL),
(2, 'Rahul', 'IT', 60000, 1),
(3, 'Priya', 'IT', 75000, 2),
(4, 'Neha', 'Finance', 50000, 1),
(5, 'Rohan', 'IT', 80000, 2),
(6, 'Anjali', 'HR', 45000, 1),
(7, 'Suresh', 'Finance', 65000, 4),
(8, 'Pooja', 'IT', 70000, 3);
select * from employees;

-- 1. Display all employees whose salary is greater than 60,000.
with HighSalary as(
select * from employees
where salary > 60000)
select * from HighSalary;

-- 2. Find the average salary of each department.
with DeptSalary as(
select department, avg(salary) as avg_salary from employees
group by department)
select * from DeptSalary;

-- 3. Find departments whose average salary is greater than 60,000.
with DeptSalary as(
select department, avg(salary) as avg_salary from employees
group by department
),
HighDept as(
select * from DeptSalary where avg_salary > 60000)
select * from HighDept;

use advance;
select * from customers;
select * from orders;

-- 1. Use a CTE to get all customers who live in Delhi.
with delhi_customers as(
select * from customers where city = 'Delhi')
select * from delhi_customers;

-- 2. Use a CTE to calculate how many orders each customer has.
with order_count as(
select customer_id, count(order_id) as total_order from orders
group by customer_id)
select c.customer_name, oc.total_order from customers c
left join order_count oc on c.customer_id = oc.customer_id;

-- we can write same as another code
with order_count as(
select customer_id, count(order_id) as total_order from orders
group by customer_id),
Each_Order as (
select c.customer_name, oc.total_order from customers c
left join order_count oc on c.customer_id = oc.customer_id)
select * from Each_Order;

-- 3. Use a CTE to find total amount spent by each customer.
with TotalAmount as(
select customer_id, sum(amount) as total from orders
group by customer_id),
EachEmp as(
select c.customer_name, ta.total from customers c
left join TotalAmount ta on c.customer_id = ta.customer_id)
select * from EachEmp;

-- 4. Use a CTE to get all orders where amount > 1000.
with HighValue as(
select * from orders where amount > 1000)
select * from HighValue;

-- 5. Use a CTE to get the latest (most recent) order for each customer.
with LatestOrder as(
select customer_id,order_date,max(order_id) as latest_order from orders
group by customer_id,order_date),
LatestEmp as(
select c.customer_name, l.latest_order from customers c
left join LatestOrder l on c.customer_id = l.customer_id)
select * from LatestOrder;

-- 6. Month-wise sales using CTE
with month_sale as (
select date_format(order_date,'%Y-%m') as sale_month,
sum(amount) as total_amount from orders
group by sale_month)
select * from month_sale;

-- 11. Find city-wise spending
with SpendCity as(
select customer_id, sum(amount) as total from orders
group by customer_id),
ResultSpend as(
select c.city,sum(s.total) from customers c
left join SpendCity s on c.customer_id = s.customer_id
group by c.city)
select * from ResultSpend;

select * from customers;
select * from orders;

-- problems basic to advance in cte
use ad_cte;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    age INT,
    manager_id INT
);
INSERT INTO Employees VALUES
(1,'Alice','HR',50000,30,NULL),
(2,'Bob','IT',70000,35,1),
(3,'Charlie','Finance',60000,32,1),
(4,'David','IT',80000,40,2),
(5,'Eva','HR',45000,28,1),
(6,'Frank','Finance',55000,31,3),
(7,'Grace','IT',90000,45,2),
(8,'Henry','Sales',40000,26,4),
(9,'Ivy','Sales',42000,27,4),
(10,'Jack','HR',48000,29,1);
select * from employees;

-- 1. Display All Employees using CTE
with AllEmp as(
select * from employees)
select * from AllEmp;

-- 2. Employees with Salary Greater than 60000
with HighSalary as(
select * from employees where salary > 60000)
select * from HighSalary;

-- 3. Employees from IT Department
with ITEmp as(
select * from employees where department like 'IT')
select * from ITEmp;

-- 4. Average Salary
with AvgSalary as(
select avg(salary) as avg_salary from employees)
select * from AvgSalary;

-- 5. Employees Above Average Salary
with AvgSal as(
select avg(salary) as avg_salary from employees
)
select * from employees where salary > (
select avg_salary from AvgSal
);

-- 6. Department-wise Maximum Salary
with MaxSalary as(
select department, max(salary) as max_salary from employees
group by department)
select * from MaxSalary;

-- 7. Department-wise Employee Count
with EmpCount as(
select department, count(*) from employees
group by department)
select * from EmpCount;

-- 8. Employees Older than 30
with OldEmp as(
select * from employees where age > 30)
select * from OldEmp;

-- 9. Top 3 Highest Paid Employees
with TopEmp as(
select * from employees
order by salary desc limit 3)
select * from TopEmp;

-- 10. Employees Earning Between 45000 and 70000
with SalaryRange as(
select * from employees where salary 
between 45000 and 70000)
select * from SalaryRange;

-- 11. Total Salary by Department
with TotalDept as(
select department, sum(salary) from employees
group by department)
select * from TotalDept;

-- 12. Employee Rank by Salary
with SalaryRank as(
select emp_name,salary, rank()
over (order by salary desc)as salary_rank from employees)
select * from SalaryRank;

-- 13. Dense Rank by Salary
with SalaryDense as(
select emp_name,salary, dense_rank()
over (order by salary desc)as salary_dense from employees)
select * from SalaryDense;

-- 14. Row Number
with SalaryRow as(
select emp_name,salary, row_number()
over (order by salary desc)as salary_row from employees)
select * from SalaryRow;

select * from employees;

-- recusive_cte _______________________
/*WITH RECURSIVE cte_name AS
(
    -- Anchor Member
    SELECT ...

    UNION ALL

    -- Recursive Member
    SELECT ...
    FROM table_name
    JOIN cte_name
        ON condition
)
SELECT *
FROM cte_name;*/

use ad_cte;
CREATE TABLE user (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);
INSERT INTO user VALUES
(1,'Alice',NULL),
(2,'Bob',1),
(3,'Charlie',1),
(4,'David',2),
(5,'Eva',2),
(6,'Frank',3),
(7,'Grace',4);
select * from user;

-- 1. find recursive member
with recursive UserHiera as(
-- Anchor Member
select emp_id,emp_name,manager_id, 1 as level from user
where manager_id is null
union all
-- Recursive Member
select u.emp_id,u.emp_name,u.manager_id,uh.level + 1 from user u
join UserHiera uh on u.manager_id = uh.emp_id)
select * from UserHiera;

-- 2. Print Numbers from 1 to 10
with recursive Numbers as(
select 1 as num
union all
select num + 1 from Numbers where num < 10
)
select * from Numbers;

-- 3. Multiplication Table of 5
with recursive Table5 as(
select 1 as n,5 as number,5 as result
union all
select n+1,number,(n+1)*number from Table5 where n < 10)
select number,n,result from Table5;

-- 4. Generate Calendar Dates
with recursive Calender as(
select date('2026-01-01') as dt
union all
select dt + interval 1 day
from Calender
where dt < '2026-01-10')
select * from Calender;


select * from user;


