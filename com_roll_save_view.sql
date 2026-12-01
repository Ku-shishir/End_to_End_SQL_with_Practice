-- commit, rollback, savepoint ______________________
use roll;
create table roll_com(
id int primary key,
name varchar(255) not null,
percent int,
age int,
gender varchar(20),
phone int,
city varchar(255)
);
insert into roll_com(id,name,percent,age,gender,phone,city)values
(1,'Ram',45,19,'M',4022,'Agra'),
(2,'Srita',55,22,'F',4027,'Delhi'),
(3,'Salman',62,20,'M',4023,'Agra'),
(4,'Juhi',47,18,'F',4024,'Bhopal'),
(5,'Anil',74,22,'M',4025,'Agra'),
(6,'John',64,21,'M',4029,'Delhi'),
(7,'Shahid',52,20,'M',4021,'Agra');
select * from roll_com;

-- update operation ___________________ (commit)
set sql_safe_updates = 0;
start transaction;
update roll_com set city = 'kolkata' where id = 1;
commit;
rollback;    -- never rollback because , commit permanently save in the table (we can rollback everything before commit)

-- delete opration ___________________ (rollback)
select * from roll_com;
set sql_safe_updates = 0;
start transaction;
delete from roll_com where id = 7;
rollback;    -- it can be rollback because we don't use commit before rollback.

-- saveponit ____________________
select * from roll_com;
set sql_safe_updates = 0;
start transaction;

-- create savepoint 1
savepoint sp1;
update roll_com set city = 'kolkata' where id = 1;

-- create saveponit 2
savepoint sp2;
delete from roll_com where id = 7;

select * from roll_com;

rollback to sp2;
rollback to sp1;

commit;
-- 1. Why do we write START TRANSACTION?
/*START TRANSACTION; tells MySQL:
"From this point onward, treat the following SQL statements as one transaction.
 Don't permanently save the changes until I explicitly say COMMIT."
Without START TRANSACTION, what happens depends on autocommit.*/

-- manually operation on commit and rollback
select * from roll;
update roll set age = 22 where id = 5;
SET autocommit = 0;
update roll set age = 30 where id = 1;
commit;

update roll set age = 60 where id = 5;
rollback;
SET autocommit = 1;


-- view _____________________ (it work like same original table without condition)
select * from roll_com;
create or replace view roll_view as select * from roll_com;
select * from roll_view;
drop view roll_view;

insert into roll_view values(8,'rahul',93,12,'M',3024,'kerla');
insert into roll_com values(9,'mami',90,32,'F',3029,'goa');

-- with condition ______________
select * from roll_com;
create or replace view roll_copy as select * from roll_com
where gender like 'M';
select * from roll_copy;
drop view roll_copy;

insert into roll_copy values(10,'umi',90,32,'F',3099,'goa');    -- not insert here, it inserted on main table.
insert into roll_copy values(11,'kio',30,12,'M',3093,'goa');    -- here it will insert

-- it perform work only which provide main table other wise not work(not error)
select * from roll_com;
select * from roll_copy;
update roll_copy set gender = 'M' where id = 4;
update roll_copy set age = 24 where id = 1;
start transaction;
delete from roll_copy where id = 1;
rollback;
delete from roll_copy where id = 2;

