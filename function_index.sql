-- sql functions ____________________
use mixer;
select 'Hello World' as basic;

-- 1. Functions to add two numbers
delimiter $$
create function add_num(a int , b int) returns int
deterministic
begin
return a + b;
end $$
delimiter ; 
select add_num(10,20) as sum;
drop function add_num;

-- 2. function to find square number
delimiter $$
create function square(n int) returns int
deterministic
begin
return n * n;
end $$
delimiter ;
select square(5) as sq;

-- 3.function to find maximum of two numbers
delimiter $$
create function max_num(a int, b int) returns varchar(200)
deterministic
begin
if a > b then
	return 'a is greater than b';
else
    return 'b is greater than a';
end if;
end $$
delimiter ;
select max_num(10,20) as maximum;
drop function max_num;

-- 4. function to check even or odd
delimiter $$
create function even_odd(n int) returns varchar(40)
deterministic
begin
if mod(n,2) = 0 then
    return 'Even';
else
    return 'Odd';
end if;
end $$
select even_odd(5) as result;

-- 5. function to calculate annual salary
delimiter $$
create function annual_salary(monthly_salary decimal(10,2)) returns decimal(10,2)
deterministic
begin
return monthly_salary * 12;
end $$
delimiter ;
select annual_salary(5000) as result;

-- index _______________________
use class;
select * from sale;
select count(*) from sale;     -- 4258
select * from sale where price = 12.91;
explain analyze select * from sale where price = 12.91;
explain select * from sale where Price = 12.91;
explain format = json select * from sale where Price = 12.91;

select * from olympic;
select * from olympic where name = 'A Dijiang';
explain analyze select * from olympic where name = 'A Dijiang';
explain select * from olympic where name = 'A Dijiang';

create index name_inx on olympic(name);
show index from olympic;
drop index name_inx on olympic;

-- clustered index ................
use silicon;
create table employee(
emp_id int primary key,   -- Automatically create clustered index
name varchar(200),
salary decimal(10,2)
);
show index from employee;

select * from customer;
create clustered index idx_last_name on customer(last_name);