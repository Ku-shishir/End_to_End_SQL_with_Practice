-- create and drop database and table ......................

create database chain;
create database if not exists power;
drop database chain;
drop database if exists power;

create database graph;
use graph;

create table class(
id int not null,
name varchar(255) not null);

create table room(
id int not null,
name varchar(255) not null);

create table event(
name varchar(255) not null,
id int unique);

drop table room;
drop table if exists event;
truncate table event;
insert into event(name, id) values
('Akash',100),
('Rahul',101),
('Mahesh',102),
('Karan',103),
('Saswat',104);
select * from event;

create table stu(
id int primary key,
name varchar(255),
marks float,
salary decimal(6,2));
show tables;

describe stu;
insert into stu(id, name, marks, salary) values
(1,'muna',78.45, 5886.58),
(2,'aman',58.78, 3236.56),
(3,'suman',65.45, 5636.28),
(4,'rakesh',98.55, 9036.50);
select * from stu;


-- All constraints of SQL ......................
-- 1. not null ____________________
create table if not exists village(
id int not null,
name varchar(255));
insert into village(id, name) values
(1,'shishir'),
(2,'kumar');
-- (NULL,'rahul');    -- it will get error
truncate table village;
select * from village;

-- 2. unique ______________________
create table unit(
id int not null,
name varchar(255),
email varchar(255) unique);
insert into unit(id, name, email) values
(1,'shishir','shi@'),
(2,'kumar','ku@'),
(3,'rahul','rahu@');
select * from unit;
truncate table unit;

create table if not exists user(
id int not null,
name varchar(255) unique,
age int not null,
email varchar(255),
constraint u_email unique(email));
insert into user(id, name, email, age) values
(1,'shishir','shi@',12),
(2,'kumar','ku@',23),
(3,'rahul','rahul@',34);
select * from user;
truncate table user;
drop table user;

-- 3. primary key ______________________
create table emp(
id int primary key,
-- id int not null unique,
name varchar(255) unique,
age int not null);
insert into emp values(1,'amit', 23);
insert into emp values(2,'sumit', 43);
insert into emp values(3,'rahul', 53);
select * from emp;

-- 4. foreign key ______________________
create table market(
id int,
name varchar(255),
age int not null,
primary key(id));
select * from market;
INSERT INTO market(id,name,age)
VALUES
(2,'A',20),
(3,'B',25),
(4,'C',30),
(6,'D',35);

create table if not exists orders(
user_id int,
order_id int,
emp_name varchar(255),
age int not null,
primary key(user_id),
foreign key(order_id) references market(id));
INSERT INTO orders(user_id,order_id,emp_name,age)   -- foreign key can have dupicate value
VALUES
(1,4,'shi',12),
(2,2,'ku',15),
(3,3,'tilu',22),
(4,4,'milu',32);
select * from orders;
truncate table orders;
drop table orders;
drop table market;

-- 3. check ______________________
create table if not exists vote(
id int primary key,
name varchar(255) not null,
age int not null check(age >= 18 AND age <= 90));
insert into vote(id, name,age) values
(10,'raj',19),
(11,'rahul',34),
(12,'rajat',18);
select * from vote;

-- 6. default __________________
create table home(
id int primary key,
name varchar(45),
gender varchar(45) default "other");
insert into home(id,name,gender) values
(1,'shi','male'),
(2,NULL, default),
(3,'shahil','female'),
(4,'liku', default),
(7,'sita', NULL);
select * from home;
truncate table home;
insert into home(id, name) values
(8,'kulu'),
(9, 'silu');
insert into home(id,name,gender) values
(10,'liku',null),
(11,'sita', default),
(12,null, 'female');

create table pass(
id int primary key,
jrn_date datetime default current_timestamp);
insert into pass(id, jrn_date) values
(1, default),
(2, default), 
(3, default);
select * from pass;
truncate table pass;
drop table pass;

-- 7. auto_increment __________________
create table auto(
id int primary key auto_increment,
age int not null,
grade varchar(23));
insert into auto(age, grade) values
(23, 'A'),
(45, 'B');
select * from auto;





