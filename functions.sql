-- sql functions and operations .......................
select 'Hello World' as name;
-- retrieve data __________________
use class;
select * from tips;
select total_bill as 'total bill', sex as gender, size from tips;
select sex, total_bill * size as mote from tips;
select sex, size + 10 as size_10 from tips;

-- distinct data __________________
select * from olympic;
select distinct noc from olympic;
select distinct sport from olympic;
select distinct medal from olympic;

-- comparision and logical operator _____________________
select * from olympic;
select * from olympic where noc = 'IND';
select noc,years,sport,event,medal, sex from olympic where noc = 'IND';
select * from olympic where age <= 20 and sex = 'F';
select name, noc from olympic where sport = 'Gymnastics';
select * from olympic where age between 10 and 15;
select * from olympic where age = 15 and height = 177;
select * from olympic where age > 50;
select city, noc from olympic where noc like 'CHN' or noc like 'NED';
select * from olympic where team like 'China' and sport like 'judo';
select sport, medal, city, noc from olympic where noc in ('CHN', 'NED', 'USA');

-- wild cards __________________
select * from sale;
select Category from sale where Category like 'p%';   -- first letter p
select Category from sale where Category like '%n';   -- last letter n
select Category from sale where Category like 'p%' or Category like '%n';   -- first letter p and last letter n
select location from sale where location like '_k';    -- second letter is k (which word contain only 2 character)
select location from sale where location like '___ada%';
select * from olympic;
select team from olympic where team like '%na%';     -- na at any position 
select team from olympic where team like 'n%s%';    -- first letter n and last letter s
select team from olympic where team like '_e%';     -- e issecond position (which word contain any number characters)
select team from olympic where team like '_et%';
select team from olympic where team like '_et';
select team from olympic where team like '_____';     -- contain only 5 character

-- sql string functions _______________________
select * from olympic;
select team, upper(team) as up_team from olympic;
select noc, lower(noc) as low_noc from olympic;
select team, substring(team,1,3) as sub_team from olympic;
select team, upper(substring(team,1,3)) as sub_up from olympic;
select team, noc, concat(team,'--->',noc) as notion from olympic;
select team, noc, concat(upper(team),'---->', noc) as notion from olympic;
select team, length(team) as letter_count from olympic;
select noc, replace(noc,'NED','NOD') as noc_change from olympic;

-- sql aggregate functions ____________________
select * from sale;
select count(*) from sale;   -- count row
select count(price) as c_price from sale;
select sum(price) as total from sale;
select min(price) as min_price from sale;
select max(price) as max_price from sale;
select avg(price) as avg_price from sale;
select ceil(avg(price)) as ceil_price from sale;
select floor(avg(price)) as floor_price from sale;
select round(avg(price),2) as round_price from sale;
select count(distinct(Category)) as dict_count from sale;

-- sql timestamp _______________
select now();
select curdate();
select curtime();
select current_time();
select current_date();

-- sql extract functions ____________________
select * from sale;
select Date, extract(month from Date) as date_month from sale;
select Date, extract(year from Date) as date_year from sale;
select Date, extract(day from Date) as date_day from sale;
select Date, extract(week from Date) as date_week from sale;
select Date, extract(hour from Date) as date_hour from sale;
select Date, extract(minute from Date) as date_mimute from sale;
select Date, dayofweek(Date) as date_week from sale;
select Date, dayofyear(Date) as date_year from sale;
select Date, dayname(Date) as date_name from sale;
select Date, dayofmonth(Date) as date_month from sale;

-- problems ____________________
-- 1. Extract domain from email
select substring_index('shishir@gmail.com','@',-1) as domain;

-- Make a part of phone number for privacy
select concat(left('9938547107',3),'*****', right('9938547107',2)) as masked_phone;

-- 3. Generate a unique reference code
select concat('INV-', LPAD(12345,6,'0')) as invoice_code;

-- 4. Extract first name from full name
select substring_index('shishir kumar palai',' ',2) as `first name`;

-- 5. standardlize phone numbers (removes dashes)
select replace('993-854-7107','-','')as clean_number;

-- 6. format price with currency
select concat('$',format(1234.567,2)) as formated_price;

-- 7. validate if an email contains '@'
select if(locate('@','shi@gmail.com') > 0,'Valid', 'Invalid') as email_validation;

-- 8. extract year from a date string
select left('2025-11-08',4) as ex_year;

-- 9. Find duplicate values in a column (Example : username)
use mixer;
select * from marks;
select subject, count(*) as dupli from marks group by subject having count(*) > 1;

-- 10. extract file extension from filename
select substring_index('document.pdf','.',-1) as file_extension;

-- 11. remove extra spaces from user input
select trim('  Hello Shishir  ') as trim_text;

-- 12. create a user friendly slug for urls
select lower(replace('My Blog Title',' ','-')) as url_slug;

-- 13. replace null value with a default string
select ifnull(null, 'N/A') as `default value`;

-- 14. check if string start with specific word
select if(left('Hello shishir',5) = 'Hello', 'Yes','No') as start_hello;

-- 15. Generate a simple password hash
select md5('mypassword') as pass;

-- advance date and time functions _____________________
use class;
select * from sale;

select now();
select sysdate();
select utc_timestamp();
select utc_date();
select utc_time();
select localtime();
select localtimestamp();

select year('2026-07-10');
select * from sale where year(date) = '2020';
select * from sale where month(date) = '1';
select * from sale where day(date) = '8';
select * from sale where dayname(date) = 'monday';
select * from sale where year(date) = '2020' and month(date) = '2' and day(date) = '10';
select * from sale where monthname(date) = 'january' and dayname(date) = 'monday' and year(date) = '2020';

-- date arithematic functions _____________________
select * from sale;
select adddate('2026-07-10',30);
select distinct(year(date)) from sale;
select * from sale where date between '2020-06-06' and '2020-07-06';
select * from sale where date between '2020-06-06' and adddate('2020-07-06',2);
select datediff('2025-06-16','2024-06-10');

-- miscellaneous date and time ____________________
select last_day('2025-03-01');
select makedate('2025',389);
select to_days('2025-01-01');
select sec_to_time('3600');
select time_to_sec('2');

