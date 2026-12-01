-- joins ______________________
use joining;
create table customers(
customer_id int primary key,
customer_name varchar(100),
city varchar(50));
insert into customers(customer_id,customer_name,city) values
(1,'Alice','New York'),
(2,'Bob','Chicago'),
(3,'Charlie','Los Angeles'),
(4,'David','Miami'),
(5,'Emma','Boston');
select * from customers;

create table orders(
order_id int primary key,
cust_id int,
product varchar(100),
foreign key(cust_id) references customers(customer_id));
insert into orders (order_id, cust_id,product) values
(101,1,'Laptop'),
(102,1,'Phone'),
(103,2,'Tablet'),
(104,3,'Keyboard');
select * from orders;

describe orders;
describe customers;

-- inner join _____________________
select * from customers c
inner join orders o
on c.customer_id = o.cust_id;

-- left join ______________________
select * from customers c
left join orders o
on c.customer_id = o.cust_id;

-- right join _____________________
select * from customers c
right join orders o
on c.customer_id = o.cust_id;

-- full outer join _____________________
select * from customers c
left join orders o
on c.customer_id = o.cust_id
union
select * from customers c
right join orders o
on c.customer_id = o.cust_id;

-- cross join _____________________
select * from customers c
cross join orders o;

select c.customer_name, o.product from customers c
cross join orders o;

-- left join (with null check) __________________
select * from customers c
left join orders o
on o.cust_id is null;

-- right join (with null check) __________________
select * from customers c
right join orders o
on c.customer_id is null;

-- full outer join (null check) __________________
select * from customers c
left join orders o
on c.customer_id = o.cust_id
union
select * from customers c
right join orders o
on c.customer_id = o.cust_id
where c.customer_id is null or o.cust_id is null;

-- self join ____________________
select A.customer_name, B.customer_name, A.city
from customers A
join customers B
on A.city = B.city;

-- union ____________________
use mixer;
select * from students;
select * from courses;

select student_name from students
union
select course_name from courses;

select student_name from students
union all
select course_name from courses;

-- join operation on 3 tables _______________________
use joining;
create table courses(
course_id int primary key,
course_name varchar(100),
duration varchar(20));
INSERT INTO courses (course_id, course_name, duration) VALUES
(101, 'B.Tech', '4 Years'),
(102, 'BCA', '3 Years'),
(103, 'MCA', '2 Years'),
(104, 'MBA', '2 Years');
select * from courses;

create table students(
student_id int primary key,
student_name varchar(233),
age int,
city varchar(45),
course_id int,
foreign key(course_id) references courses(course_id));
INSERT INTO students (student_id, student_name, age, city, course_id) VALUES
(1, 'Alice', 20, 'New York', 101),
(2, 'Bob', 21, 'Chicago', 102),
(3, 'Charlie', 22, 'Miami', 101),
(4, 'David', 23, 'Boston', 103),
(5, 'Emma', 20, 'Dallas', 102),
(6, 'Frank', 24, 'Seattle', NULL);
select * from students;

create table subjects(
subject_id int primary key,
subject_name varchar(100),
student_id int,
foreign key(student_id) references students(student_id));
INSERT INTO subjects (subject_id, subject_name, student_id) VALUES
(1, 'Database Management', 1),
(2, 'Operating Systems', 1),
(3, 'Python Programming', 2),
(4, 'Computer Networks', 3),
(5, 'Machine Learning', 4),
(6, 'Data Structures', 5);
select * from subjects;

use mixer;
select * from students;
select * from courses;
select * from marks;


-- inner join ***************
select s.student_name, c.course_name, m.subject, m.score
from students s
inner join courses c on s.course_id = c.course_id
inner join marks m on s.student_id = m.student_id;

-- left join **************
select s.student_name, c.course_name, m.subject, m.score
from students s
left join courses c on s.course_id = c.course_id
left join marks m on s.student_id = m.student_id;

-- right join **************
select s.student_name, c.course_name, m.subject, m.score
from students s
right join courses c on s.course_id = c.course_id
right join marks m on s.student_id = m.student_id;

-- join problems ___________________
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
select s.student_name, avg(m.score) as avg_marks from students s
join marks m
on s.student_id = m.student_id
group by s.student_name;

-- 6.Show the highest score obtained by each student.
select s.student_name, max(m.score) as highest_score from students s
join marks m
on s.student_id = m.student_id
group by s.student_name order by highest_score asc;

-- 7.Show the total number of subjects each student has marks in.
select s.student_name,count(subject) as subject_count, sum(m.score) as total from students s 
join marks m
on s.student_id = m.student_id
group by s.student_id;

-- 8.Show students who have no course assigned.
select s.student_name from students s
left join courses c
on s.course_id = c.course_id
where c.course_name is null;

-- 9.Show all courses and their instructors where at least one student is enrolled.
select c.course_name, c.instructor from students s
join courses c
on s.course_id = c.course_id;

-- 10.Show all courses with no student enrolled.
select c.course_name from students s
right join courses c 
on s.course_id = c.course_id
where s.course_id is null;

-- 11.Show all students, their course, and their marks (combined data).
select s.student_name, c.course_name, m.score from students s
left join courses c on s.course_id = c.course_id
right join marks m on s.student_id = m.student_id;

-- 12.Show the average marks per course (based on students enrolled).
select c.course_name, avg(m.score) avg_marks from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by c.course_name;

-- 13.List all students who scored above 85 in any subject.
select s.student_name, m.subject, m.score from students s
right join marks m
on s.student_id = m.student_id
where m.score >= 85;

-- 14.Find the student with the highest average score.
select s.student_name, avg(m.score) as avg_score from students s
right join marks m
on s.student_id = m.student_id
group by s.student_name
order by avg_score desc limit 1;

-- 15.Show all combinations of students and courses (Cartesian product).
select s.student_name, c.course_name from students s
cross join courses c;

-- 16.Display employee names and their salary increament by 10% as 'New salary'
select * from employee;
select emp_name, salary, salary + (salary * 10 /100) as increament from employee;

-- 17.Count how many employees have salaries above 60000.
select count(emp_name) as above_60000 from employee where salary > 60000;

-- 18.find duplicate values in a column (example : username)
select * from marks;
select subject, count(*) as dupli from marks group by subject having dupli > 1;

-- 19.Show the average age of students enrolled in each course.
select c.course_name, s.age from students s
join courses c
on s.course_id = c.course_id;

-- 20.List the course name and the number of students enrolled in each.
select c.course_name, count(s.student_id) as total_student from students s 
right join courses c
on s.course_id = c.course_id
group by c.course_name;

-- 21.Display all students who scored more than 80 in any subject.
select s.student_name, m.score from students s
right join marks m
on s.student_id = m.student_id
where m.score > 80;

-- 22.List all subjects taught under the Machine Learning course.
select c.course_name, m.subject from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
where c.course_name like 'Machine Learning';

-- 23.Show students with their course name and their total score across all subjects.
select s.student_name, c.course_name, sum(m.score) as total from students s
left join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by s.student_name, c.course_name;

-- 24.Display the instructor and the average marks of students in their course.
select c.instructor, avg(m.score) as avg_score from students s
right join courses c on s.course_id = c.course_id
left join marks m on s.student_id = m.student_id
group by c.instructor;

-- 25.Find students who scored less than 80 in at least one subject.
select s.student_name, m.subject, m.score from students s
join marks m
on s.student_id = m.student_id
where m.score <= 80;

-- 26.Show the number of subjects per course.
select c.course_name, count(m.subject) as sub_count from students s
right join courses c on s.course_id = c.course_id
left join marks m on s.student_id = m.student_id
group by c.course_name;

-- 27.List students with their course and average score, ordered by highest score first.
select s.student_name, c.course_name, avg(m.score) avg_score from students s
left join courses c on s.course_id = c.course_id 
join marks m on s.student_id = m.student_id
group by s.student_name, c.course_name
order by avg_score desc;

-- 28.Show students whose names start with ‘A’ or ‘C’ and their course.
select s.student_name, c.course_name from students s
join courses c
on s.course_id = c.course_id
where s.student_name like 'a%' or s.student_name like 'c%';

-- 29.List all courses handled by instructors whose names start with 'Dr.'
select course_name, instructor from courses where instructor like 'Dr.%';

-- 30.Show all students who are older than 21 and their course.
select s.student_name, s.age, c.course_name
from students s
left join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
where s.age > 21
group by s.student_name,c.course_name,s.age;

-- 31.Display the course name and the highest score achieved by any student in that course.
select c.course_name, max(m.score) as highest_score from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by c.course_name;

-- 32.Show students who scored in multiple subjects (more than one mark entry).
select s.student_name 
from students s
join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
group by s.student_name;

-- 33.Show students enrolled in courses taught by ‘Dr. Green’ or ‘Prof. Allen’.
select s.student_name, c.instructor from students s
right join courses c
on s.course_id = c.course_id
where c.instructor in ('Dr. Green','Prof. Allen');

-- 34.Display students with their subjects, but only for those whose average score is above 85.
select s.student_name, m.subject, avg(m.score) as avg_score from students s
right join marks m on s.student_id = m.student_id
group by s.student_name,m.subject
having avg_score > 85;

-- 35.Display students who are not enrolled in any course but have marks.
select s.student_name, c.course_name, m.score from students s
left join courses c on s.course_id = c.course_id
join marks m on s.student_id = m.student_id
where s.course_id is null;

-- 36.Show students and their instructors, sorted alphabetically by instructor.
select s.student_name, c.instructor from students s
right join courses c on s.course_id = c.course_id
order by c.instructor asc;

-- 37.List all instructors and how many students they teach.
select c.instructor, count(s.student_name)as stu_count from students s
right join courses c on s.course_id = c.course_id
group by c.instructor;

-- sub query _____________________
use class;
show tables;
select * from sale;

select * from sale where price > (select avg(price) from sale); 

select location from sale where category in(
select category from sale where category like 'p%');

select location from sale where category like 'p%';

-- second highest revenue
select revenue from sale order by revenue desc limit 2;
select max(revenue) from sale where revenue < (select max(revenue) from sale);
select max(revenue) from sale where revenue not in (select max(revenue) from sale);
select count(distinct(revenue)) from sale;
select revenue from sale s1 where 3-1 =
(select count(distinct(revenue)) from sale s2 where s2.revenue > s1.revenue);

-- single row subquery ____________________
use sub;
create table employee(
emp_id int primary key,
emp_name varchar(50),
department varchar(50),
salary int,
manager_id int);
INSERT INTO Employee VALUES
(1,'Alice','HR',50000,NULL),
(2,'Bob','IT',70000,5),
(3,'Charlie','IT',65000,5),
(4,'David','Finance',60000,6),
(5,'Eva','IT',90000,NULL),
(6,'Frank','Finance',85000,NULL),
(7,'Grace','HR',55000,1),
(8,'Henry','Marketing',45000,9),
(9,'Ivy','Marketing',75000,NULL),
(10,'Jack','Sales',50000,NULL);
select * from employee;

create table departments(
dept_id int primary key,
department varchar(50),
location varchar(50)
);
INSERT INTO Departments VALUES
(101,'HR','Delhi'),
(102,'IT','Bangalore'),
(103,'Finance','Mumbai'),
(104,'Marketing','Hyderabad'),
(105,'Sales','Chennai');
select * from departments;


-- 1. find employees earning more than Alice.
select * from employee where salary > (select salary from employee where emp_name = 'Alice');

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

-- Multiple-Row subquery __________________ (IN,ANY,ALL,EXISTS) (return more than one row)
-- 1. Employees working in departments located in Bangalore or Mumbai.
select * from departments where location in ('Delhi', 'Mumbai');
select * from departments where department in (
select department from departments where location in ('Delhi', 'Mumbai'));

-- 2. Employees earning more than ALL HR employees.
select * from employee where salary > all(
select salary from employee where department = 'HR');

-- 3. Employees earning more than ANY HR employee.
select * from employee where salary > any (
select salary from employee where department = 'HR');

-- 4. Employees belonging to HR or Sales.
select * from employee where department in (
select department from departments where department in ('HR','Sales'));

-- 5. Departments having employees.
select * from departments d where exists(
select * from employee e where e.department = d.department);

-- 6. find product name in stock payment method is credit card.
select * from stock;
select trans_id from stock where `payment method` like 'Credit Card';
select * from stock where trans_id in 
(select trans_id from stock where `payment method` like 'Credit Card');

-- 3. Correlated Subquery ____________________
-- 1. Employees earning above their department average.
select * from employee e where salary > (
select avg(salary) from employee where department = e.department);

-- 2. Highest-paid employee in each department
select * from employee e where salary = (
select max(salary) from employee where department = e.department);

-- 3. Lowest-paid employee in each department.
select * from employee e where salary = (
select min(salary) from employee where department = e.department);

-- 4. Employees whose salary is greater than their manager's salary.
select * from employee e where salary > (
select salary from employee m where e.emp_id = e.manager_id);

-- 5. Employees having at least one subordinate.
select * from employee e where exists (
select * from employee m where m.manager_id = e.emp_id);

-- 4. Nested Subquery ____________________
-- 1. Employees earning more than Bob's manager.
select * from employee where salary > (
select salary from employee where emp_id = (
select manager_id from employee where emp_name = 'Bob'));

-- miscalaneous problems _________________
use mixer;
select * from students;
select * from marks;
select * from courses;

-- 1 .Show names of students whose score is higher than the overall average score.
select avg(score) from marks;
select student_name from students where student_id in (
select student_id from marks where score > (
select avg(score) from marks));

-- 2.Show all students who are taking the same course as Alice.
select student_name from students where course_id = (
select course_id from students where student_name = 'Alice');

-- 3.Find all course names where at least one student scored above 85.
select c.course_name, m.score, s.student_name from students s
right join courses c on s.course_id = c.course_id
left join marks m on s.student_id = m.student_id
where m.score > 85;

select course_name from courses where course_id in (
select s.course_id from students s
join marks m on s.student_id = m.student_id
where m.score > 85);

-- 4.Show the student name who got the highest marks.
select student_name from students where student_id = (
select student_id from marks order by score desc limit 1);


