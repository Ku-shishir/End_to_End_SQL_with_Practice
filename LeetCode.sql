create database leetcode;
use leetcode;

-- 1. Combines the table. ________________________
create table person(
personId int primary key,
lastName varchar(30),
firstName varchar(30));
insert into person (personId,lastName,firstName) values
(1,"Wang","Allen"),
(2,"Alice","Bob");
select * from person;

create table address(
addressId int primary key,
personId int,
city varchar(30),
state varchar(30));
insert into address(addressId, personId, city, state) values
(1,2,"New York City", "New York"),
(2,3,"Leetcode","California");
select * from address;

/*  The output should be
| firstName | lastName | city          | state    |
| --------- | -------- | ------------- | -------- |
| Allen     | Wang     | NULL          | NULL     |
| Bob       | Alice    | New York City | New York |
*/

select p.firstName, p.lastName, a.city, a.state from person p
left join address a
on p.personId = a.personId;

drop table person;
drop table address;

-- 2. Find second Highest Salary ________________________
create table employee(
id int primary key,
salary int);
insert into employee(id, salary) values
(1,100),
(2,200),
(3,300);
select * from employee;
/* output should be
+--------------------+
| SecondHighestSalary |
+--------------------+
|        200          |
+--------------------+
*/
select max(salary) as SecondHighestSalary from employee where salary < (
select max(salary) from employee);

drop table employee;
-- 3. Find the employees who earn more than their managers. ________________________
create table employee(
id int primary key,
name varchar(20),
salary int,
managerId int);
insert into employee(id, name, salary, managerId) values
(1, "Joe", 70000, 3),
(2, "Henry", 80000, 4),
(3, "Sam", 60000, NULL),
(4, "Max", 90000, NULL);
select * from employee;
/* output should be
+----------+
| Employee |
+----------+
|  Joe     |
+----------+
*/
select e.name as Employee from employee e
join employee m
on e.managerId = m.id
where e.salary > m.salary;

drop table employee;

-- 4. Write a solution to report all the duplicate emails. ________________________
create table person(
id int primary key,
email varchar(30));
insert into person(id, email) values 
(1,'a@b.com'),
(2,'c@d.com'),
(3,'a@b.com');
select * from person;
/* output should be
+---------+
| Email   |
+---------+
| a@b.com |
+---------+
*/
select email as Email from person group by email
having count(*) > 1;

drop table person;

-- 5. Find all customers who never order anything. ________________________
create table customers(
id int primary key,
name varchar(20));
insert into customers(id, name) values
(1, "Joe"),
(2, "Henry"),
(3, "Sam"),
(4, "Max");
select * from customers;
create table orders(
id int primary key,
customerId int,
foreign key(customerId) references customers(id));
insert into orders(id, customerId) values
(1,3),
(2,1);
select * from orders;
/* output should be
+---------+
|Customers|
+---------+
|  Henry  |
|  Max    |
+---------+
*/
select c.name as Customers from customers c
left join orders o
on c.id = o.customerId
where o.customerId is NULL;

drop table customers;
drop table orders;

-- 6. Find employees who have the highest salary in each of the departments. ________________________
create table employee(
id int primary key,
name varchar(20),
salary int,
departmentId int);
insert into employee(id, name, salary, departmentId) values
(1, "Joe", 70000, 1),
(2, "Jim", 90000, 1),
(3, "Henry", 80000, 2),
(4, "Sam", 60000, 2),
(5, "Max", 90000, 1);
select * from employee;

create table department(
id int primary key,
name varchar(30));
insert into department(id, name) values
(1, "IT"),
(2, "Sales");
select * from department;
/* output should be
| Department | Employee | Salary    |
| ---------  | -------- | --------- | 
| IT         | Jim      | 90000     |
| Sales      | Henry    | 80000     | 
| IT         | Max      | 90000     |
*/
select d.name as Department, e.name as Employee, e.salary as Salary from employee e
join department d
on e.departmentId = d.id
where e.salary = (
select max(e2.salary) from employee e2
where e2.departmentId = e.departmentId);

drop table employee;
drop table department;

-- 7. The scores should be ranked from the highest to the lowest ________________________
create table scores(
id int primary key,
score float);
insert into scores(id, score) values 
(1,3.50),
(2,3.65),
(3,4.00),
(4,3.85),
(5,4.00),
(6,3.65);
select * from scores;
/* the output should be
| score | rank |
| ----- | ---- |
| 4     | 1    |
| 4     | 1    |
| 3.85  | 2    |
| 3.65  | 3    |
| 3.65  | 3    |
| 3.5   | 4    |
*/
select score, dense_rank() over (order by score desc) as 'rank' from scores;

drop table scores;
-- 8. Find all numbers that appear at least three times consecutively. ________________________
create table logs(
id int primary key,
num int);
insert into logs(id, num) values
(1,1),
(2,1),
(3,1),
(4,2),
(5,1),
(6,2),
(7,2);
select * from logs;
/* output should be
+-----------------+
| ConsecutiveNums |
+-----------------+
| 1               |
+-----------------+
*/
select l1.num as ConsecutiveNums from logs l1
join logs l2
on l2.id = l1.id+1
join logs l3
on l3.id = l1.id+2
where l1.num = l2.num and l2.num = l3.num;

drop table logs;

-- 9. Write a solution to find the employees who are high earners in each of the departments. ________________________
create table employee(
id int primary key,
name varchar(20),
salary int,
departmentId int);
insert into employee(id, name, salary, departmentId) values
(1, "Joe", 85000, 1),
(2, "Henry", 80000, 2),
(3, "Sam", 60000, 2),
(4, "Max", 90000, 1),
(5, "Janet", 69000, 1),
(6, "Randy", 85000, 1),
(7, "Will", 70000, 1);
select * from employee;

create table department(
id int primary key,
name varchar(30));
insert into department(id, name) values
(1, "IT"),
(2, "Sales");
select * from department;
/* output should be
+------------+----------+--------+
| Department | Employee | Salary |
+------------+----------+--------+
| IT         | Max      | 90000  |
| IT         | Joe      | 85000  |
| IT         | Randy    | 85000  |
| IT         | Will     | 70000  |
| Sales      | Henry    | 80000  |
| Sales      | Sam      | 60000  |
+------------+----------+--------+
*/
select Department, Employee, Salary from (
select d.name as Department, e.name as Employee, e.salary as Salary,
dense_rank() over (partition by e.departmentId order by e.salary desc) salary_rank from employee e
join department d
on e.departmentId = d.id) as ranked_employees
where salary_rank <= 3;

drop table employee;
drop table department;

-- 10. Write a solution to delete all duplicate emails, keeping only one unique email with the smallest id. ________________________
create table person(
id int primary key,
email varchar(50));
insert into person(id, email) values
(1,'john@example.com'),
(2,'bob@example.com'),
(3,'john@example.com');
select * from person;
/* output should be 
+----+------------------+
| id | email            |
+----+------------------+
| 1  | john@example.com |
| 2  | bob@example.com  |
+----+------------------+
*/
set sql_safe_updates = 0;
delete from person where id not in(
select * from(
select min(id) from person group by email)as temp);

drop table person;