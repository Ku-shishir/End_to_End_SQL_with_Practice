-- sql alter command ___________________
use class;
show tables;
select * from city;
alter table city add column emotion varchar(255) not null default "smile";
alter table city drop column emotion;
alter table city change column flim movie varchar(255);
alter table city change column `per pollute` pollute varchar(233);
alter table city change column pollute `per pollute` varchar(233);
alter table city modify batch varchar(244);
describe city;
alter table city rename to market;
select * from market;
alter table market rename to city;
alter table city add constraint Cname unique(`si no.`);
alter table city drop constraint Cname;
show columns from city;
select database();

-- sql update and delete ____________________
select * from city;
set sql_safe_updates = 0;
update city set movie = null where movie like 'Thala';
update city set app = null where app = 'youtube';
update city set app = 'jio' where city = 'hydarbad';
alter table city change column movie gerne varchar(67);
update city set month = 'june' where month like 'october';
update city set gerne = 'Thala' where batch between 30 and 70;
update city set app = 'instagram', gerne = 'uri' where city like 'amritswar';
update city set app = 'gpt', gerne = 'tiger' where month like 'november';

set sql_safe_updates = 0;
select * from city;
delete from city where app = 'jio';
delete from city where date < 21 and gerne like 'uri';

-- order by query execution __________________
select * from sale;
select `units sold`, price, abs(price - `units sold`) as abs_price from sale;
select * from sale order by revenue;
select price, category, `units returned`, (price * `units returned`) as actual from sale order by price desc;
select category, price, revenue from sale order by price asc limit 10;

-- group by query execution ____________________
select * from sale;
select categoty, sum(price) from sale;     -- it get error
select category, round(sum(price),2) as total from sale group by category order by total desc limit 5;
select location, sum(`units returned`) as return_rate from sale group by location order by return_rate desc;
select category, sum(`units sold` - `units returned`) as actual_sold from sale group by category order by actual_sold asc limit 5;
select category, date, dayofmonth(date) as date_month, sum(`units sold`) as total from sale
group by category,date, date_month;
select date, dayname(Date) as date_name, sum(price) as total from sale group by date, date_name order by date;

-- having query execution __________________
select * from sale;
select category, sum(price) as total from sale group by category order by total desc;
select category, sum(price) as total from sale group by category having total > 10000;
select category, sum(price) as total from sale group by category having total > 10000 order by total desc;

select * from olympic;
select noc, count(sex) as man from olympic group by noc having man >= 50 order by man desc;
select noc, sport, count(sex) as man from olympic where noc = 'USA' group by noc, sport
having man >= 10 order by man desc;
select noc, sport, count(sex) as man from olympic group by noc, sport
having man >= 10 and noc = 'USA' order by man desc;

