use class;
select * from app;
select id, cat, sum(id) over (partition by cat order by id) as total from app;
select id, cat, avg(id) over (partition by cat order by id) as average from app;
select id, cat, count(id) over (partition by cat order by id) as total from app;
select id, cat, min(id) over (partition by cat order by id) as average from app;
select id, cat, max(id) over (partition by cat order by id) as total from app;

select id,cat, row_number() over (order by id) as 'row_no' from app;
select id, rank() over (order by id) as 'rank_no' from app;
select id, dense_rank() over (order by id) as 'denserank_no' from app;
select id, percent_rank() over (order by id) as 'percentrank_no' from app;
select id, first_value(id) over (order by id) as 'first_value' from app;
select id, last_value(id) over (order by id) as 'last_value' from app;
select id, lead(id) over (order by id) as 'lead value' from app;
select id, lag(id) over (order by id) as 'lag value' from app;
select id, lead(id,2) over (order by id) as 'lead value' from app;
select id, lag(id,2) over (order by id) as 'lag value' from app;
--Q Divide employees into 4 equal salary groups (quartiles).
select emp_name,salary,ntile(4) over (order by salary) as quartile from man;

-- Q Divide employees into 10 equal parts (deciles).
select emp_name,salary,ntile(10) over (order by salary desc) as decile from man;

use class;
select * from sale;
select category, revenue, sum(revenue) over 
(partition by category order by revenue desc) as total from sale;

-- problems ________________________
use advance;
select * from man;
-- 1. Assign a row number to each employee ordered by salary descending.
select emp_id,emp_name,salary, row_number() over (order by salary desc) as row_num from man;

-- 2. Assign row numbers within each department.
select emp_id,emp_name,dept,salary, row_number() over (partition by dept order by salary)
as dept_row from man;

-- 3. Rank employees by salary.
select emp_id,emp_name, salary, rank() over (order by salary desc) as rank_salary from man;

-- 4. Dense rank employees by salary.
select emp_id,emp_name, salary, dense_rank() over (order by salary desc)
 as dense_salary from man;

-- 5. Rank employees within each department by salary.
select emp_id,emp_name,dept,salary,rank() over (partition by dept order by salary desc)
as dept_salary from man;

-- 6. Show each employee’s salary and average salary of all employees.
select emp_name,salary,avg(salary) over () as avg_salary from man;

-- 7. Show department-wise average salary.
select emp_name,dept,salary,avg(salary) over (partition by dept) as dept_avg from man;

-- 8. Show highest salary in each department.
select emp_name,dept,salary,max(salary) over (partition by dept) as dept_max from man;

-- 9. Show lowest salary in each department.
select emp_name,dept,salary,min(salary) over (partition by dept) as dept_min from man;

-- 10. Show salary difference from department max.
select emp_name,dept,salary,max(salary) over (partition by dept) - salary
 as diff_from_max from man;

-- 11. Running total of salary ordered by emp_id.
select emp_id,emp_name,salary,sum(salary) over (order by emp_id) as running_total from man;

-- 12. Running total of salary within each department.
select emp_id,emp_name,dept,salary,sum(salary) over (partition by dept order by emp_id)
 as running_total_dept from man;

-- 13. Running max salary.
select emp_id,emp_name,salary,max(salary) over 
(order by emp_id) as running_max from man;

-- 14. Running min salary.
select emp_id,emp_name,salary,min(salary) over 
(order by emp_id) as running_min from man;

-- 15. Running average salary.
select emp_id,emp_name,salary,avg(salary) over 
(order by emp_id) as running_avg from man;

-- 16. 3-row moving average of salary.
select emp_id,salary,avg(salary) over 
(order by emp_id rows between 2 preceding and current row) as mov_avg_3 from man;

-- 17. 5-row moving sum of salary.
select emp_id,salary, sum(salary) over 
(order by emp_id rows between 4 preceding and current row) as mov_5_sum from man;

-- 18. Previous 1 and next 1 salary average.
select emp_id,salary,avg(salary) over 
(order by emp_id rows between 2 preceding and 1 following) as mov_avg3 from man;

-- 19. Show difference between current salary and average of last 2 employees.
select emp_id,salary,salary - avg(salary) over
(order by emp_id rows between 2 preceding and 1 preceding) as diff_from_prev from man;

-- 20. Show moving maximum (last 3 rows).
select emp_id,emp_name,salary,max(salary) over
(order by emp_id rows between 2 preceding and current row) as mov_max_3 from man;

-- 21. Show previous employee’s salary (LAG).
select emp_id, emp_name,salary, lag(salary) over
(order by emp_id) as prev_salary from man;

-- 22. Show next employee’s salary (LEAD).
select emp_id, emp_name,salary, lead(salary) over
(order by emp_id) as prev_salary from man;

-- 23. Salary difference with previous employee.
select emp_id,salary,
salary - lag(salary) over (order by emp_id)as diff_prev from man;

-- 24. Salary difference with next employee.
select emp_id,salary,
salary - lead(salary) over (order by emp_id)as next_prev from man;

-- 25. Previous and next joining date.
select emp_id,emp_name,joining_date,
lag(joining_date) over (order by joining_date) as prev_join,
lead(joining_date) over (order by joining_date) as next_join from man;

-- 26. Divide employees into 4 equal salary groups (quartiles).
select emp_name,salary,ntile(4) over (order by salary) as quartile from man;

-- 27. Divide employees into 10 equal parts (deciles).
select emp_name,salary,ntile(10) over (order by salary desc) as decile from man;

-- 28. Show salary percentile rank (PERCENT_RANK).
select emp_id,salary, percent_rank() over (order by salary) as `percent rank` from man;

-- 29. Show cumulative distribution of salary.
select emp_name,salary,cume_dist() over (order by salary) as `cume dist` from man;

-- 30. Show top 20% highest paid employees.
select emp_name,salary from (
select emp_name,salary, ntile(5) over (order by salary desc) as bucket from man) as t
where bucket = 1;

-- 31. Rank employees by joining date within each department.
select emp_name,dept,joining_date,rank() over (partition by dept order by joining_date)
as join_rank from man;

-- 32. Running total per department by joining date.
select emp_name,dept,salary,joining_date,sum(salary) over 
(partition by dept order by joining_date) as run_date from man;

-- 33. Show how many employees joined before each employee (cumulative count).
select emp_name, joining_date, count(*) over (order by joining_date) as join_count
from man;

-- 34. Show employees who earn more than their department average.
select emp_name,dept,salary from (
select emp_name,salary,dept,avg(salary) over (partition by dept) as dept_avg from man)
as t where dept_avg < salary;

-- 35. Show salary rank + running total + percent_rank.
select emp_name, salary,rank() over (order by salary desc) rank_salary,
sum(salary) over (order by salary desc) as running_total,
percent_rank() over (order by salary desc) as percent_salary from man;

-- 36. Show previous 2 salaries and next 2 salaries.
select emp_id,salary,
lag(salary,2) over (order by emp_id) as prev2,
lead(salary,2) over (order by emp_id) as next2 from man; 

-- 37. Calculate rolling average of last 4 salaries.
select emp_name,salary,avg(salary) over
(order by salary rows between 3 preceding and current row) as rolled from man;

-- 38. Best paid employee in each department
select emp_name,dept,salary from (
select emp_name,dept, salary,rank() over (partition by dept order by salary desc) as rnk from man)
as t where rnk = 1;

-- 39. Top 3 highest salaries in each department.
select * from (
select emp_name,dept,salary,rank() over (partition by dept order by salary desc) as top_3
from man) as t where top_3 > 3;

-- 40. Count employees in each department (window).
select emp_name,dept,count(*) over (partition by dept) as count_emp from man;



select * from man;



