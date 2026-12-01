-- Trigger ________________________
use triger;
create table employees(
emp_id int primary key,
emp_name varchar(200),
salary decimal(10,2));
insert into employees(emp_id,emp_name,salary) values
(1,'Rahul',35000.00),
(2,'Amit',45000.00),
(3,'Priya',55000.00),
(4,'Sneha',40000.00),
(5,'Rohan',60000.00),
(6,'Anjali',75000.00),
(7,'Karan',50000.00),
(8,'Neha',65000.00),
(9,'Vikas',80000.00),
(10,'Pooja',90000.00);
select * from employees;

-- 1. Before insert trigger (prevent negative salary)
delimiter $$
create trigger prevent_negative_salary before insert
on employees
for each row
begin
    if new.salary < 0 then
    set new.salary = 0;
    end if;
end $$
delimiter ;
insert into employees(emp_id,emp_name,salary) values
(11,'Sumit',-35000.00);
select * from employees;

drop trigger prevent_negative_salary;
drop trigger if exists  prevent_negative_salary;
 
-- 2. After insert trigger (log new employee)
create table employee_log(
log_id int auto_increment primary key,
message varchar(200));

delimiter $$
create trigger emp_log
after insert
on employees
for each row
begin
insert into employee_log(message) values
(concat('Employee Added:', new.emp_name));
end $$
delimiter ;

insert into employees(emp_id,emp_name,salary) values
(12,'Mukesh',35590.00);
select * from employee_log;

-- 3. Before update trigger (no negative salary)
delimiter $$
create trigger no_negative_salary
before update
on employees
for each row
begin
    if new.salary < 0 then
    set new.salary = old.salary;
    end if;
end $$
delimiter ;

set sql_safe_updates = 0;
update employees set salary = -10000
where emp_id = 2;
select * from employees;

-- 4. After update trigger (store salary changes)
create table salary_history(
history_id int auto_increment primary key,
emp_id int,
old_salary decimal(10,2),
new_salary decimal(10,2));

delimiter $$
create trigger store_salary
after update
on employees
for each row
begin
    insert into salary_history(emp_id,old_salary,new_salary) values
    (old.emp_id,old.salary,new.salary);
end $$
delimiter ;

set sql_safe_updates = 0;
update employees set salary = 89000 where emp_id = 2;
select * from employees;
select * from salary_history;

-- before delete trigger (don't delete high salary)
delimiter $$
create trigger not_delete_salary
before delete
on employees
for each row
begin
    if old.salary > 100000 then
    signal sqlstate '45000'
    set message_text = 'Cannot delete high salary employee';
    end if;
end $$
delimiter ;

set sql_safe_updates = 0;
start transaction;
delete from employees where emp_id = 13;     -- it get error
rollback;
select * from employees;

insert into employees(emp_id,emp_name,salary) values
(13,'kesab',325590.00);

-- 6. After delete trigger (store deleted employee)
create table deleted_employee(
emp_id int,
emp_name varchar(200),
salary decimal(10,2));

delimiter $$
create trigger deleted_employee
after delete
on employees
for each row
begin
    insert into deleted_employee values (old.emp_id,old.emp_name,old.salary);
end $$
delimiter ;

set sql_safe_updates = 0;
delete from employees where emp_id = 12;
select * from deleted_employee;

-- 7. Before insert trigger (convert name to uppercase)
create table students(
id int primary key,
name varchar(34),
marks int);

delimiter $$
create trigger uppre_name
before insert
on students
for each row
begin
    set new.name = upper(new.name);
end $$
delimiter ;

insert into students values(1,'Rahul',89);
insert into students values(2,'sumit',89);
select * from students;

-- 8. Before insert trigger (age validation)
create table users(
id int primary key,
name varchar(233),
age int);

delimiter $$
create trigger check_age
before insert
on users
for each row
begin
    if new.age < 18 then
    signal sqlstate '45000'
    set message_text = 'Age must be at least 18';
    end if;
end $$
delimiter ;

insert into users values (1,'Ramesh',15);

-- Query optimization _______________________
use advance;
select * from customers;

-- How much time is taken
explain select * from customers where customer_name like "s%";
explain select * from customers as c where customer_name like "s%";
explain select * from customers where customer_id = 4;
explain analyze select * from customers where customer_name like "s%";

-- Optimize data retrival
use class;
select * from olympic;    -- Bad
explain analyze select * from olympic;    -- It took 0.079
-- select column which need
select name, noc,`event`,`years` from olympic;     -- Good
explain analyze select name, noc,`event`,`years` from olympic;   -- it took 0.037

-- b. Filter early with where
select team,noc,`years` from olympic;    -- Bad
select games, noc, `years` from olympic where noc like 'USA';    -- Good

-- use limit / top for pagination
select name,noc,`event`,years,team,games from olympic;    -- Bad
select name,noc,`event`,years,team,games from olympic limit 0,10;    -- Good
select * from olympic limit 20,40;     -- Good

-- Join optimization
use business;
select * from orders;
select * from products;

-- select column which needed
select * from products p    -- Bad
join orders o
on p.product_id = o.product_id;

select p.product_name,p.price,o.quantity from products p
join orders o
on p.product_id = o.product_id;

-- b. filtering before where condition
explain analyze select p.product_name,p.price,p.category, o.quantity from products p
join orders o     -- Bad
on p.product_id = o.product_id
where p.category = 'Accessories';

explain analyze select p.product_name,p.price,p.category,o.quantity from products p
join orders o     -- Good
on p.product_id = o.product_id
and p.category = 'Accessories';

-- c. using pagination 
explain analyze select p.product_name,p.price, o.quantity from products p       -- Bad
join orders o
on p.product_id = o.product_id;

explain analyze select p.product_name,p.price,o.quantity from products p    -- Good
join orders o
on p.product_id = o.product_id
limit 5;

-- union optimization _____________________
explain analyze select * from products
union
select * from orders;

explain analyze select * from products
union all
select * from orders;

-- Avoid <> in where clause
explain analyze select * from products where category <> 'Accessories';     -- Bad
explain analyze select * from products where category = 'Electronics';      -- Good

/* ----------- 5. use EXISTS instead of IN ---------- */
explain analyze select * from orders where product_id in (select product_id from products where price > 20000);   -- Bad

/* -> Nested loop inner join  (cost=3.5 rows=5) (actual time=0.101..0.169 rows=6 loops=1)
     -> Filter: (products.price > 20000.00)  (cost=1.75 rows=5) (actual time=0.0588..0.0776 rows=6 loops=1)
         -> Table scan on products  (cost=1.75 rows=15) (actu... */
         
explain analyze select * from orders o where exists (select 1 from products p where p.product_id = o.product_id and  p.price > 20000);     -- Good

/*-> Nested loop inner join  (cost=3.5 rows=5) (actual time=0.0875..0.141 rows=6 loops=1)
     -> Filter: (p.price > 20000.00)  (cost=1.75 rows=5) (actual time=0.0495..0.0676 rows=6 loops=1)
         -> Table scan on p  (cost=1.75 rows=15) (actual time=0.045...*/


-- use common expresion table instead of sub-query
-- use store procedure
