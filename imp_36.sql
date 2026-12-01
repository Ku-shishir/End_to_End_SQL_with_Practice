create database sql_36;
use sql_36;

-- ========================= (OWN) ===============================
create table own(
id int primary key auto_increment,
col1 varchar(50),
col2 varchar(50));
insert into own(col1, col2) values
('Alice', 'Delhi'),
('Alice', 'Delhi'),
('Bob', 'Mumbai'),
('Bob', 'Mumbai'),
('Bob', 'Mumbai'),
('Charlie', 'Pune'),
('David', 'Delhi'),
('David', 'Bangalore');
select * from own;

-- =========================== (DEPARTMENT) =============================
create table department(
department_id int primary key,
department_name varchar(100));
insert into department(department_id, department_name) values
(101, 'Data Science'),
(102, 'Engineering'),
(103, 'Marketing'),
(104, 'Finance'),
(105, 'Human Resources');
select * from department;

-- ======================== (EMPLOYEE) ================================ (EMPLOYEE -> DEPARTMENT)
create table employee(
employee_id int primary key,
name varchar(100),
department_id int,
salary decimal(10,2),
hire_date date,
foreign key(department_id) references department(department_id));
insert into employee(employee_id, name, department_id, salary, hire_date) values
(1, 'Rahul', 101, 95000, '2023-01-10'),
(2, 'Priya', 102, 120000, '2022-06-15'),
(3, 'Amit', 101, 85000, '2023-03-18'),
(4, 'Sneha', 103, 70000, '2024-02-10'),
(5, 'Ravi', 102, 110000, '2021-09-20'),
(6, 'Neha', 104, 60000, '2023-07-22'),
(7, 'Arjun', 101, 85000, '2023-11-05'),
(8, 'Pooja', 105, 55000, '2024-05-25'),
(9, 'Vikas', 102, 105000, '2022-12-31'),
(10, 'Kiran', NULL, 65000, '2023-08-19');
select * from employee;

-- =========================== (CUSTOMERS) =============================
create table customers(
customer_id int primary key,
customer_name varchar(100),
email varchar(150),
city varchar(100));
insert into customers(customer_id, customer_name, email, city) values
(1, 'Ankit', 'ankit@gmail.com', 'Delhi'),
(2, 'Rohit', 'rohit@gmail.com', 'Mumbai'),
(3, 'Priyanka', 'priyanka@gmail.com', 'Bangalore'),
(4, 'Sneha', 'sneha@gmail.com', 'Pune'),
(5, 'Vivek', 'vivek@gmail.com', 'Hyderabad'),
(6, 'Neha', 'neha@gmail.com', 'Chennai'),
(7, 'Aman', 'aman@gmail.com', 'Kolkata'),
(8, 'Kavita', 'kavita@gmail.com', 'Bhubaneswar');
select * from customers;

-- =========================== (ORDERS) ============================= (ORDERS -> CUSTOMERS)
create table orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal(10,2),
region varchar(50),
foreign key (customer_id) references customers(customer_id));
insert into orders(order_id, customer_id, order_date, total_amount, region) values 
(1001, 1, '2023-01-05', 1200, 'North'),
(1002, 1, '2023-02-10', 1500, 'North'),
(1003, 1, '2023-03-12', 1800, 'North'),
(1004, 1, '2023-04-08', 900, 'North'),
(1005, 1, '2023-05-15', 2100, 'North'),
(1006, 1, '2023-06-20', 1700, 'North'),
(1007, 1, '2023-07-11', 2500, 'North'),
(1008, 1, '2023-08-18', 1300, 'North'),
(1009, 1, '2023-09-09', 2200, 'North'),
(1010, 1, '2023-10-14', 1900, 'North'),
(1011, 1, '2023-11-21', 2800, 'North'),
(1012, 1, '2023-12-25', 3200, 'North'),
(1013, 2, '2023-02-10', 500, 'West'),
(1014, 2, '2023-02-11', 800, 'West'),
(1015, 2, '2023-04-15', 1200, 'West'),
(1016, 2, '2026-08-20', 1500, 'West'),
(1017, 3, '2024-01-10', 2000, 'South'),
(1018, 3, '2024-06-15', 1800, 'South'),
(1019, 4, '2025-11-20', 1000, 'East'),
(1020, 4, '2026-02-10', 1300, 'East'),
(1021, 4, '2026-07-15', 1700, 'East'),
(1022, 5, '2023-06-05', 750, 'South'),
(1023, 5, '2025-01-15', 1100, 'South'),
(1024, 6, '2024-03-20', 950, 'South'),
(1025, 6, '2026-08-25', 2100, 'South'),
(1026, 7, '2025-05-10', 1400, 'East'),
(1027, 7, '2026-08-28', 1600, 'East'),
(1028, 8, '2023-12-10', 600, 'East'),
(1029, 8, '2024-01-10', 900, 'East'),
(1030, 8, '2024-02-10', 1200, 'East');
select * from orders;

-- =========================== (RETURNS) =============================
create table returns(
return_id int primary key,
order_id int,
customer_id int,
product_id int,
return_date date);
insert into returns(return_id, order_id, customer_id, product_id, return_date) values
(1, 1013, 2, 201, '2023-02-20'),
(2, 1017, 3, 202, '2024-01-20'),
(3, 1022, 5, 203, '2023-06-15');
select * from returns;

-- ========================== (PRODUCTS) ==============================
create table products(
product_id int primary key,
product_name varchar(100),
category varchar(100),
price decimal(10,2));
insert into products(product_id, product_name, category, price) values
(201, 'Laptop', 'Electronics', 75000),
(202, 'Smartphone', 'Electronics', 45000),
(203, 'Headphones', 'Electronics', 3000),
(204, 'Keyboard', 'Accessories', 1500),
(205, 'Mouse', 'Accessories', 800),
(206, 'Monitor', 'Electronics', 18000),
(207, 'Printer', 'Electronics', 12000),
(208, 'Webcam', 'Accessories', 5000);
select * from products;

-- ========================== (SALES) ============================== (SALES -> PRODUCTS)
create table sales(
sale_id int primary key,
product_id int,
quantity int,
price decimal(10,2),
sale_date date,
foreign key (product_id) references products(product_id));
insert into sales(sale_id, product_id, quantity, price, sale_date) values 
(1, 201, 2, 75000, '2026-01-05'),
(2, 202, 5, 45000, '2026-01-10'),
(3, 203, 10, 3000, '2026-01-15'),
(4, 204, 20, 1500, '2026-02-05'),
(5, 205, 30, 800, '2026-02-10'),
(6, 201, 1, 75000, '2026-02-15'),
(7, 202, 8, 45000, '2026-03-01'),
(8, 203, 15, 3000, '2026-03-10'),
(9, 204, 25, 1500, '2026-03-15'),
(10, 205, 40, 800, '2026-04-01'),
(11, 206, 5, 18000, '2026-04-10'),
(12, 207, 3, 12000, '2026-04-15'),
(13, 201, 3, 75000, '2026-05-05'),
(14, 202, 10, 45000, '2026-05-20'),
(15, 205, 50, 800, '2026-06-01');
select * from sales;
-- ========================================================
-- All tabels
select * from own;
select * from department;
select * from employee;    -- (employee -> department)
select * from customers;
select * from orders;      -- (orders -> customers)
select * from returns;
select * from products;
select * from sales;       -- (sales -> prodects)
-- ========================================================
-- Q1. Find duplidate records in a table______________________ (Amazon)
select * from own;
select col1, count(*) from own group by col1 having count(*) > 1;                 -- duplicate value in specific column
select col1, col2, count(*) from own group by col1, col2 having count(*) > 1;     -- duplicate records in table

-- Q2. Retrieve the second highest salary from employee table__________________ (Amazon)
select * from employee;
select salary from employee order by salary desc limit 3;
select max(salary) as '2nd_salary' from employee where salary < (
select max(salary) from employee);

select * from(
select *, dense_rank() over (order by salary desc) as '2nd_salary' from employee) as t where 2nd_salary = 2;

-- Q3. Find Employee without department__________________ (Uber)
select * from employee;
select * from department;
select e.* from employee e
left join department d
on e.department_id = d.department_id
where e.department_id is null;

-- Q4. Calculate the total revenue per product__________________ (PayPal)
select * from sales;
select product_id, sum(quantity * price) as revenue from sales group by product_id order by revenue desc;

-- Q5. Get the top 3-highest-paid employees______________________ (Google) 
select * from employee;
select * from employee order by salary desc limit 3;

-- Q6. Customers who made purchases but never returned products (Walmart)
select * from orders;
select * from customers;
select * from returns;

select c.customer_id,c.customer_name from customers c
join orders o
on c.customer_id = o.customer_id
where c.customer_id not in(select customer_id from returns);

-- Q7. Show the count of order per customer___________________ (Meta)
select * from orders;
select customer_id, count(order_id) as order_count from orders group by customer_id;

-- Q8. Retrieve all employees who joined in 2023____________________ (Amazone)
select * from employee;
select * from employee where year(hire_date) = 2023;
select * from employee where extract(year from hire_date) = 2023;

-- Q9. Calculate average order value per customer________________ (Microsoft)
select * from orders;
select customer_id, avg(total_amount)as avg_order from orders group by customer_id order by avg_order desc;

-- Q10. Get the latest order placed by each customer__________________ (Uber)
select * from orders;
select customer_id, max(order_date) as latest_order from orders group by customer_id order by latest_order desc;

-- Q11. Find the products that were never sold____________________
select * from products;
select * from sales;

select p.product_id, p.product_name, s.quantity from products p
left join sales s
on p.product_id = s.product_id
where p.product_id is null;

-- Q12. Identify the most selling product____________________ (Adobe/Walmart)
select * from sales;
select * from products;

select product_id, sum(quantity) as sell_pro from sales group by product_id order by sell_pro desc;

select p.product_name, sum(s.quantity) as most_sell from sales s
left join products p 
on s.product_id = p.product_id
group by product_name order by most_sell desc;

-- Q13. Get Total revenue and number of orders per region_________________________ (Meta)
select * from orders;
select region, sum(total_amount)as revenue, count(order_id)as noof_order from orders group by region;

-- Q14. Count customers with more than 5 orders_____________________ (Amazone)
select * from orders;
select count(*) as c_count from (
select customer_id, count(order_id) as c_order from orders group by customer_id having c_order > 5)as t;

-- Q15. Retrieve customers with orders above average order value_____________________ (PayPal)
select * from orders;
select distinct customer_id from orders where total_amount > (
select avg(total_amount) from orders);

-- Q16. Find all employees hired on weekends______________________ (Google)
select * from employee;
select dayofweek(hire_date) from employee;
select * from employee where dayofweek(hire_date) in (0,7);

-- Q17. Find all employees with salary between 50000 and 100000____________________ (Mocrosoft)
select * from employee;
select * from employee where salary between 50000 and 100000;

-- Q18. Get monthly sales revenue and order count___________________ (Google)
select * from orders;
select date_format(order_date, '%Y-%m')as month,
sum(total_amount) as revenue,
 count(order_id) as order_count from orders
 group by date_format(order_date, '%Y-%m');  -- we can give month also

-- Q19. Rank employee by salary  within each department__________________________ (Amazone)
select * from employee;
select employee_id, department_id, salary, rank() over (partition by department_id order by salary desc) as rnk_salary
from employee;

-- Q20. Find customer who placed orders every month in 2023______________________ (Meta)
select * from orders;
select customer_id from orders where year(order_date) = 2023 group by customer_id having count(distinct date_format(order_date, '%Y-%m')) = 12; 

-- Q21. Find moving average of sales over the last 3 days_______________________ (Microsoft)
select * from orders;
select order_date, total_amount, avg(total_amount) over (order by order_date rows between 2 preceding and current row) as mov3 from orders;

-- Q22. Identify the first and last order date for each customer________________________ (Uber)
select * from orders;
select customer_id, max(order_date)as f_date, min(order_date)as l_date from orders group by customer_id;

-- Q23. Show product sales distribution (percent of total revenue)__________________________ (PayPal)
select * from sales;
with TotalRevenue as(
select sum(quantity * price) as total from sales)
select s.product_id,
          sum(s.quantity * s.price)as revenue,
          sum(s.quantity * s.price) * 100 / t.total
from sales s
cross join TotalRevenue t
group by s.product_id, t.total;

-- Q24. Retrieve customers who made consecutive purchases(2 days)_______________________ (Walmart)
/*select * from orders;
with TwoCust as(
select customer_id, order_date, lag(order_date)
over (partition by customer_id order by order_date) as perv_order_date from orders)
select customer_id, order_date, perv_order_date from TwoCust
where order_date - perv_order_date = interval '1' day;*/


WITH TwoCust AS (
SELECT customer_id, order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_date FROM Orders
)
SELECT  customer_id, order_date, prev_order_date FROM TwoCust
WHERE DATEDIFF(order_date, prev_order_date) = 1;

				
-- Q25. Find churned customers(no orders in the last 6 month)______________________ (Amazone)
select * from orders;
SELECT customer_id
FROM Orders
GROUP BY customer_id
HAVING MAX(order_date) < (NOW() - INTERVAL 6 MONTH);

SELECT customer_id
FROM Orders
GROUP BY customer_id
HAVING MAX(order_date) < (CURRENT_DATE - INTERVAL 6 MONTH);


-- Q26. Calculate cumulative revenue by day_______________________ (Adobe)




-- Q27. Identify top-performing departments by average salary_____________________ (Google)
select * from employee;



-- Q28. Find customers who ordered more than the average number of orders per customer_____________________ (Meta)
select * from orders;



-- Q29. Calculate revenue generated from new customers(first-timke orders)______________________ (Microsoft)
select * from orders;



-- Q30. Find the percentage of employees in each department______________________ (Uber)
select * from employee;



-- Q31. Retrieve the maximum  salary difference within each department__________________ (PayPal)
select * from employee;



-- Q32. Find products that contribute to 80% of the revenue(pareto principle)_____________________ (Walmart)
select * from sales;



-- Q33. Show last purchase for each customer along with order amount___________________ (Google)
select * from orders;



-- Q34. Calculate average time between two purchases for each customer____________________ (Meta)
select * from orders;



-- Q35. Calculate year-over-year growth in revenue____________________ (Microsoft)
select * from orders;



-- Q36. Detect customers whose purchase amount is higher than their historical 90th percentile___________________ (Amozone)
select * from orders;
