-- join problems .............................
use mixer;
select * from students;
select * from courses;
select * from marks;

-- 1.Show each student’s course name and instructor.
select s.student_name, c.course_name, c.instructor from students s
join courses c
on s.course_id = c.course_id;

-- 2.Display all students and their course names (including those with no course).
select s.student_name, c.course_name from students s
left join courses c
on s.course_id = c.course_id;

-- 3.Show all courses and the students enrolled in them (include courses with no students).
select s.student_name, c.course_name from students s
right join courses c
on s.course_id = c.course_id;

-- 4.List each student’s subjects and marks.
select s.student_name, m.subject, m.score from students s
right join marks m
on s.student_id = m.student_id;

-- 5.Show each student’s average marks.
select s.student_name, avg(m.score)as avg_marks from students s
join marks m
on s.student_id = m.student_id
group by s.student_name;

-- 6.Show the highest score obtained by each student.
select s.student_name, max(m.score)as max_marks from students s
join marks m
on s.student_id = m.student_id
group by s.student_name order by max_marks desc;

-- 7.Show the total number of subjects each student has marks in.
select s.student_name, count(m.subject) as count_sub from students s
join marks m
on s.student_id = m.student_id
group by s.student_name order by count_sub;

-- 8.Show students who have no course assigned.
select s.student_name, c.course_name from students s
left join courses c
on s.course_id = c.course_id
where c.course_name is null;

-- 9.Show all courses and their instructors where at least one student is enrolled.
select c.coursE_name, c.instructor from students s
join courses c
on s.course_id = c.course_id;

-- 10.Show all courses with no student enrolled.
select c.course_name from students s
right join courses c
on s.course_id = c.course_id
where s.course_id is null;

-- 11.Show all students, their course, and their marks (combined data).
select s.student_name, c.course_name, m.score from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id;

-- 12.Show the average marks per course (based on students enrolled).
select c.course_name, avg(m.score) as avg_marks from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by c.course_name order by avg_marks desc;

-- 13.List all students who scored above 85 in any subject.
select s.student_name, m.subject, m.score from students s
join marks m
on s.student_id = m.student_id
where m.score > 85 order by m.score desc;

-- 14.Find the student with the highest average score.
select s.student_name, avg(m.score)as avg_score from students s
join marks m
on s.student_id = m.student_id
group by s.student_name
order by avg_score desc limit 1;

-- 15.Show all combinations of students and courses (Cartesian product).
select s.student_name, c.course_name from students s
cross join courses c;

-- 16.Display employee names and their salary increament by 10% as 'New salary'
select * from employee;
select emp_name, salary, salary + (salary * 10 /100) as increment from employee;

-- 17.List the course name and the number of students enrolled in each.
select c.course_name, count(s.student_id)as num_stu from students s
right join courses c
on s.course_id = c.course_id
group by c.course_name;

-- 18.List all subjects taught under the Machine Learning course.
select m.subject, c.course_name from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
where c.course_name like 'Machine Learning';

-- 19.Show students with their course name and their total score across all subjects.
select s.student_name, c.course_name, sum(m.score) as total from students s
left join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by s.student_name, c.course_name;

-- 20.Show all students who are older than 21 and their course.
select s.student_name, s.age, c.course_name
from students s
left join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
where s.age > 21
group by s.student_name, s.age, c.course_name;

-- 21.Show students enrolled in courses taught by ‘Dr. Green’ or ‘Prof. Allen’.
select s.student_name, c.instructor from students s
right join courses c
on s.course_id = c.course_id
where c.instructor in ('Prof. Allen','Dr. Green');

-- 22.Display students with their subjects, but only for those whose average score is above 85.
select s.student_name, m.subject, avg(m.score) as avg_score from students s
right join marks m on s.student_id = m.student_id
group by s.student_name, m.subject
having avg_score > 85;

-- sub query ..............................
-- single row subquery _______
use sub;
select * from employee;
select * from departments;

-- 1. find employees earning more than Alice.
select * from employee where salary > (
select salary from employee where emp_name = 'Alice');

-- 2. Find employees in the same department as David.
select * from employee where department = (
select department from employee where emp_name = 'David');

-- 3. Find employees whose manager is Eva.
select * from employee where manager_id = (
select emp_id from employee where emp_name = 'Eva');

-- 4. Find employees earning more than the minimum salary.
select * from employee where salary > (
select min(salary) from employee);

-- 5. Find employees earning the highest salary.
select * from employee where salary = (
select max(salary) from employee);

-- Multiple-Row subquery _______ (IN,ANY,ALL,EXISTS) (return more than one row)
-- 1. Employees working in departments located in Bangalore or Mumbai.
select * from departments;
select * from departments where location in ('Bangalore', 'Mumbai');
select * from departments where department in (
select department from departments where location in ('Bangalore', 'Mumbai'));

-- 2. Employees earning more than ALL HR employees.
select * from employee where salary > all(
select salary from employee where department = 'HR');

-- 3. Employees earning more than ANY HR employee.
select * from employee where salary > any(
select salary from employee where department = 'HR');

-- 4. Employees belonging to HR or Sales.
select * from departments;
select * from departments where department in (
select department from departments where department in ('HR', 'Sales'));

-- 5. Departments having employees.
select * from departments d where exists (
select * from employee e where e.department = d.department);

-- 6. find product name in stock payment method is credit card.
select * from stock;
select `product name`, `payment method` from stock where `payment method` = 'credit card';

-- 3. Correlated Subquery ______
-- 1. Employees earning above their department average.
select * from employee;
select * from employee e where salary > (
select avg(salary) from employee e1 where e1.department = e.department);

-- 2. Highest-paid employee in each department
select * from employee e where salary = (
select max(salary) from employee e1 where e1.department = e.department);

-- 3. Lowest-paid employee in each department.
select * from employee e where salary = (
select min(salary) from employee e1 where e1.department = e.department);

-- 4. Employees whose salary is greater than their manager's salary.
select * from employee e where salary > (
select salary from employee m where e.manager_id = e.emp_id);

-- 5. Employees having at least one subordinate.
select * from employee e where exists (
select * from employee m where m.manager_id = e.emp_id);

-- 4. Nested Subquery ______
-- 1. Employees earning more than Bob's manager.
select * from employee;
select * from employee where salary > all(
select salary from employee where emp_id = (
select manager_id from employee where emp_name = 'Bob'));

-- miscalaneous problems _____
use mixer;
select * from students;
select * from marks;
select * from courses;

-- 1 .Show names of students whose score is higher than the overall average score.
select student_name from students where student_id in (
select student_id from marks where score > (
select avg(score) from marks));

-- 2.Show all students who are taking the same course as Alice.
select student_name from students where course_id = (
select course_id from students where student_name = 'Alice');

-- 3.Find all course names where at least one student scored above 85.
select c.course_name, m.score from students s
right join courses c on s.course_id = c.course_id
left join marks m on s.student_id = m.student_id
where m.score > 85;

select course_name from courses where course_id in (
select course_id from students s
join marks m on s.student_id = m.student_id
where m.score > 85);

-- 4.Show the student name who got the highest marks.
select student_name from students where student_id = (
select student_id from marks order by score desc limit 1);

-- windows function problems ...........................
use advance;
select * from man;
-- 1. Assign a row number to each employee ordered by salary descending.
select *, row_number() over (order by salary desc) as row_num from man;

-- 2. Assign row numbers within each department.
select emp_name, dept, salary, row_number() over (partition by dept order by salary desc) as dept_salary
from man;

-- 3. Rank employees by salary.
select emp_name, salary, rank() over (order by salary desc) rnk_salary from man;

-- 4. Rank employees within each department by salary.
select emp_name, dept, salary, rank() over (partition by dept order by salary desc) as rnk_dept
from man;

-- 5. Show each employee’s salary and average salary of all employees.
select emp_name, salary, avg(salary) over () as avg_salary from man;

-- 6. Show salary difference from department max.
select emp_name,dept, salary, max(salary) over (partition by dept) - salary as difF_max from man;

-- 7. Running total of salary ordered by emp_id.
select emp_id, emp_name, salary, sum(salary) over (order by emp_id) as run_salary from man;

-- 8. Running total of salary within each department.
select emp_id, emp_name,dept, salary, sum(salary) over (partition by dept order by emp_id) as run_salary
from man;

-- 9. Running max salary.
select emp_id, emp_name,salary, max(salary) over (order by emp_id) run_max from man;

-- 10. 3-row moving average of salary.
select emp_id, emp_name, salary, avg(salary) over
(order by emp_id rows between 2 preceding and current row) as three_mov from man;

-- 11. 5-row moving sum of salary.
select emp_id, emp_name, salary, avg(salary) over
(order by emp_id rows between 4 preceding and current row) as five_run from man;

-- 12. Previous 1 and next 1 salary average.
select emp_id, salary, avg(salary) over (order by emp_id rows between 2 preceding and 1 following)
as one_prev from man;

-- 13. Show moving maximum (last 3 rows).
select emp_id, salary, max(salary) over (order by emp_id rows between 2 preceding and current row)
as mov_max_3 from man;

-- 14. Show previous employee’s salary (LAG).
select emp_id, salary, lag(salary) over (order by emp_id) prev_salary from man;

-- 15. Salary difference with previous employee.
select emp_id, salary, salary - lag(salary) over (order by emp_id) as diff_prev from man;

-- 16. Previous and next joining date.
select emp_id, joining_date,
lag(joining_date) over (order by joining_date) as prev_date,
lead(joining_date) over (order by joining_date) as next_date from man;

-- 17. Divide employees into 4 equal salary groups (quartiles).
select emp_name, salary, ntile(4) over (order by salary) as quartile from man;

-- 18. Divide employees into 10 equal parts (deciles).
select emp_name, salary, ntile(10) over (order by salary) as quartile from man;

-- 19. Show cumulative distribution of salary.
select emp_name, salary, cume_dist() over (order by salary) as cume_salary from man;

-- 20. Show top 20% highest paid employees.
select * from (
select emp_name, salary, ntile(5) over (order by salary desc) as bucket from man) as t
where bucket = 1;

-- 21. Running total per department by joining date.
select emp_name, salary, dept, joining_date, sum(salary) over 
(partition by dept order by joining_date) as run_date from man;

-- 22. Show employees who earn more than their department average.
select * from(
select dept, salary, avg(salary) over (partition by dept) as dept_avg
from man)as t where salary > dept_avg;

-- 23. Show salary rank + running total + percent_rank.
select emp_name, salary,rank() over (order by salary desc) rank_salary,
sum(salary) over (order by salary desc) as running_total,
percent_rank() over (order by salary desc) as percent_salary from man;

-- 24. Show previous 2 salaries and next 2 salaries.
select emp_id, salary, lag(salary) over (order by emp_id) as lag_salary,
lead(salary) over (order by emp_id)as lead_salary from man;

-- 25. Best paid employee in each department
select * from (
select emp_name,dept, salary, dense_rank() over (partition by dept order by salary desc) as max_salary
from man) as t where max_salary = 1;

-- 26. Count employees in each department (window).
select emp_name, dept, count(*) over (partition by dept) as emp_count from man;

-- single table problems ......................
use practics;
select * from employee;
-- 1.Show employees whose bonus is between 4000 and 8000.
select * from employee where bonus between 4000 and 8000;

-- 2.Show employees whose position is not “Developer”.
select * from employee where position <> 'Developer';

-- 3.Find the maximum and minimum salary in the company.
select max(salary) as max_salary, min(salary) min_salary from employee;

-- 4.Find how many unique departments exist.
select distinct department from employee;

-- 5. Find the number of employees per department.
select department, count(*) as emp_no from employee group by department;

-- 6.Show only departments where total salary > 250000.
select department, sum(salary) as total from employee group by department having total > 250000;

-- 7.Find departments having more than 3 employees.
select department, count(*) as emp_no from employee group by department having emp_no > 3;

-- 8.Find employees who earn the maximum salary.
select * from employee where salary = (
select max(salary) from employee);

-- 9.Find the second highest salary.
select max(salary) from employee where salary < (
select max(salary) from employee);
 
 -- 10.Find employees who earn the second highest salary.
 select * from employee where salary = (
select max(salary) from employee where salary < (
select max(salary) from employee));

-- 11.Find employees whose salary is above the average salary.
select * from employee where salary > (
select avg(salary) from employee);

-- 12.Find employees whose bonus is equal to the maximum bonus in the company.
select * from employee where bonus = (
select max(bonus) from employee);

-- 13.Find departments that have at least one employee earning more than 80,000.
select distinct department from employee where department in (
select department from employee where salary > 80000);

-- 14.Find the 2nd highest salary using DENSE_RANK().
select * from (
select *, dense_rank() over (order by salary desc) as 2nd_salary from employee) as t
where 2nd_salary = 2;

-- 15.Find duplicate salary values.
select salary, count(*) dupli from employee group by salary having dupli > 1;

-- 16.Show department and highest-paid employee in each department (using subquery)
select * from employee e where salary = (
select max(salary) from employee e1 where e1.department = e.department);

-- 17.Count how many employees earn more than 50,000 in each location.
select location,count(*)as high_emp from employee where salary > 50000 group by location;

-- second highest salary in every method ______
select emp_name, salary from employee order by salary desc limit 1 offset 1;

select emp_name, salary from employee order by salary desc limit 1, 1;

-- Deleting duplicate records _____
use practics;
select * from students;
set sql_safe_updates = 0;

start transaction;
delete from students where geek_id not in(
select * from (
select min(geek_id) from students group by geek_rank)as temp);

rollback;

-- Add new column and some value in there.________
use advance;
select * from employee;

alter table employee add column level varchar(100);
set sql_safe_updates = 0;

update employee set level = (case
when salary > 70000 then 'High'
when salary > 50000 and salary < 70000 then 'Medium'
else 'Low'
end);

alter table employee drop column level;

-- common table expression(CTE).............................
use store_cte;
select * from employees;

-- 1. Display all employees whose salary is greater than 60,000.
with HighSalary as(
select * from employees where salary > 60000)
select * from HighSalary;

-- 2. Find departments whose average salary is greater than 60,000.
with HighDept as(
select department, avg(salary) as avg_salary from employees group by department),
HighSalary as(
select * from HighDept where avg_salary > 60000)
select * from HighSalary;

with HighDept as(
select department, avg(salary) as avg_salary from employees group by department)
select * from HighDept where avg_salary > 60000;

use advance;
select * from customers;
select * from orders;

-- 3. Use a CTE to calculate how many orders each customer has.
with HowOrder as(
select customer_id, count(order_id)as total_order from orders group by customer_id)
select c.customer_name, h.total_order from customers c
left join HowOrder h on c.customer_id = h.customer_id;

with order_count as(
select customer_id, count(order_id) as total_order from orders
group by customer_id),
Each_Order as (
select c.customer_name, oc.total_order from customers c
left join order_count oc on c.customer_id = oc.customer_id)
select * from Each_Order;

-- 4. Use a CTE to get the latest (most recent) order for each customer.
with LatestOrder as(
select customer_id, order_date, max(order_id)as latest_order from orders
group by customer_id, order_id),
LatestEmp as(
select c.customer_name, l.latest_order from customers c
left join LatestOrder l on c.customer_id = l.customer_id)
select * from LatestEmp;


select * from customers;
select * from orders;


-- 4. Month-wise sales using CTE.
with MonthWise as(
select date_format(order_date,'%Y-%m') as sale_month, sum(amount) as total from orders
group by sale_month)
select * from MonthWise;

-- 5. Find city-wise spending
with CitySale as(
select customer_id, sum(amount) as total_sale from orders group by customer_id),
ResultSpend as(
select c.city, sum(cs.total_sale) from customers c
left join CitySale cs on c.customer_id = cs.customer_id
group by c.city)
select * from ResultSpend;

-- ========================= (OWN) ===============================
use sql_36;
-- All tabels
select * from own;
select * from department;
select * from employee;    -- (employee -> department)
select * from customers;
select * from orders;      -- (orders -> customers)
select * from returns;
select * from products;
select * from sales;       -- (sales -> prodects)

-- Q1. Find duplidate records in a table
select * from own;
select col1, count(*) from own group by col1 having count(*) > 1;
select col1,col2, count(*) from own group by col1,col2 having count(*) > 1;

-- Q2. Retrieve the second highest salary from employee table
select * from employee;

select * from employee where salary = (
select max(salary) from employee where salary < (
select max(salary) from employee));

select * from(
select *, dense_rank() over (order by salary desc) as 2nd_salary from employee) as t
where 2nd_salary = 2;

select * from employee order by salary desc limit 1, 1;

-- Q3. Find Employee without department
select * from employee;
select * from department;

select e.* from employee e
left join department d on e.department_id = d.department_id
where e.department_id is null;

-- Q4. Calculate the total revenue per product
select * from sales;
select product_id, sum(quantity * price) as revenue from sales
group by product_id order by revenue desc;

-- Q5. Get the top 3-highest-paid employees
select * from employee;
select * from employee order by salary desc limit 3;

-- Q6. Customers who made purchases but never returned products
select * from orders;
select * from customers;
select * from returns;

select c.customer_name, c.customer_id from customers c
join orders o on c.customer_id = o.customer_id
where c.customer_id not in(
select customer_id from returns);

-- Q7. Show the count of order per customer
select * from orders;
select customer_id, count(order_id) from orders group by customer_id;

-- Q8. Retrieve all employees who joined in 2023
select * from employee;
select * from employee where year(hire_date) = '2023';
select * from employee where extract(year from hire_date) = '2023';

-- Q9. Calculate average order value per customer
select * from orders;
select customer_id, avg(total_amount) as avg_order from orders
 group by customer_id order by avg_order desc;

-- Q10. Get the latest order placed by each customer.
select * from orders;
select customer_id, max(order_date) as latest_order from orders
group by customer_id order by latest_order desc;

-- Q11. Find the products that were never sold.
select * from products;
select * from sales;

select p.product_name, p.product_id from products p
left join sales s on p.product_id = s.product_id
where p.product_id is null;

-- Q12. Identify the most selling product
select * from sales;
select * from products;
select product_id, sum(quantity) from sales group by product_id order by sum(quantity) desc;

select p.product_name, sum(s.quantity) as most_sale from products p
left join sales s on p.product_id = s.product_id
group by p.product_name order by most_sale desc;

-- Q13. Get Total revenue and number of orders per region.
select * from orders;
select region , sum(total_amount) as revenue, count(order_id) as no_order from orders
group by region order by revenue desc;

-- Q14. Count customers with more than 5 orders.
select * from orders;

select count(*) as c_count from (
select customer_id, count(*) as order_count from orders
group by customer_id having order_count > 5) as t;

-- Q15. Retrieve customers with orders above average order value
select * from orders;

select distinct customer_id from orders where total_amount > (
select avg(total_amount) from orders);

-- Q16. Find all employees hired on weekends
select * from employee;

select dayofweek(hire_date) from employee;
select * from employee where dayofweek(hire_date) in (0,7);

-- Q17. Find all employees with salary between 50000 and 100000
select * from employee;
select * from employee where salary between 50000 and 100000;

-- Q18. Get monthly sales revenue and order count
select * from orders;
select date_format(order_date, '%m') as month_sale, sum(total_amount) as revenue, count(order_id) as o_c
from orders group by month_sale order by month_sale;

-- Q19. Rank employee by salary  within each department
select * from employee;
select name, department_id, salary, rank() over (partition by department_id order by salary desc) as rnk_salary
from employee;

-- Q20. Find customer who placed orders every month in 2023
select * from orders;
select customer_id from orders where year(order_date) = '2023'
group by customer_id having count(distinct date_format(order_date, '%Y-%m') = 12);

-- Q21. Find moving average of sales over the last 3 days
select * from orders;
select order_date, total_amount, avg(total_amount) over (order by order_date rows between 2 preceding and current row)
as mov_3 from orders;

-- Q22. Identify the first and last order date for each customer
select * from orders;
select customer_id, max(order_date) as last_order, min(order_date) as first_order from orders
group by customer_id;

-- Q23. Show product sales distribution (percent of total revenue)
select * from sales;
with TotalRevenue as(
select sum(quantity * price) as total from sales)
select s.product_id,
               sum(s.quantity * s.price) as revenue,
               sum(s.quantity * s.price) * 100 / t.total
from sales s
cross join TotalRevenue t
group by s.product_id, t.total;

-- Q24. Retrieve customers who made consecutive purchases(2 days)
select * from orders;
with TwoCust as(
select customer_id, order_date, lag(order_date) over (partition by customer_id order by order_date)
as prev_order_date from orders)
select customer_id, order_date, prev_order_date from TwoCust
where datediff(order_date, prev_order_date) = 1;

-- Q25. Find churned customers(no orders in the last 6 month)
select * from orders;
select customer_id from orders group by customer_id
having max(order_date) < (now() - interval 6 month);

select now() - interval 6 month;

-- Q26. Calculate cumulative revenue by day
select * from orders;
select order_date, sum(total_amount) over (order by order_date)as cume_date from orders;

-- Q27. Identify top-performing departments by average salary
select * from employee;
select department_id, avg(salary) avg_amount from employee
group by department_id order by avg_amount desc;

-- Q28. Find customers who ordered more than the average number of orders per customer
select * from orders;
with AvgOrder as(
select customer_id, count(*)as order_count from orders
group by customer_id)
select * from AvgOrder where order_count > (select avg(total_amount) from orders);

-- Q29. Calculate revenue generated from new customers(first-time orders)
select * from orders;
with NewCust as(
select customer_id, min(order_date) as first_time_order from orders
group by customer_id)
select sum(o.total_amount) as new_revenue from orders o
join NewCust n on o.customer_id = n.customer_id
where o.order_date = n.first_time_order;

-- Q30. Find the percentage of employees in each department
select * from employee;
select department_id, count(*) as emp_count,
count(*) * 100 / (select count(*) from employee) as pct
group by department_id;

-- Q31. Retrieve the maximum  salary difference within each department
select * from employee;
select department_id, max(salary) - min(salary) as salary_diff from employee
group by department_id;






