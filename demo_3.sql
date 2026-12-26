create database com;

use com;

create table emp(
e_id int primary key auto_increment,
e_name varchar(20),
sal int,
dept_id int not null,
m_id int,
join_date date 
); 

INSERT INTO emp (e_id, e_name, sal, dept_id, m_id, join_date)
VALUES
(101, 'Rahul', 35000, 1, NULL, '2022-01-15'),
(102, 'Priya', 45000, 2, 101, '2021-05-10'),
(103, 'Amit', 30000, 1, 101, '2023-03-20'),
(104, 'Sneha', 55000, 3, NULL, '2020-08-12'),
(105, 'Rohit', 40000, 2, 102, '2022-11-05'),
(106, 'Neha', 60000, 3, 104, '2019-06-18'),
(107, 'Karan', 25000, 1, 101, '2024-02-01'),
(108, 'Pooja', 50000, 2, 102, '2021-09-25'),
(109, 'Vijay', 32000, 1, 101, '2023-07-14'),
(110, 'Anjali', 70000, 3, 104, '2018-04-22');

select * from emp;

create table dept
(
d_id int primary key,
d_name varchar(20) not null,
location varchar(20)
);

INSERT INTO dept
VALUES
(1, 'IT', 'Pune'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Bangalore'),
(4, 'Marketing', 'Delhi');

alter table emp
add constraint fk_emp_dept
foreign key (dept_id)
references dept(d_id);

CREATE TABLE pro (
    p_id INT PRIMARY KEY,
    p_name VARCHAR(30) NOT NULL,
    e_id INT,
    budget INT,
    FOREIGN KEY (e_id) REFERENCES emp(e_id)
);

INSERT INTO pro
VALUES
(201, 'Website', 101, 100000),
(202, 'Payroll', 102, 80000),
(203, 'App Development', 103, 150000),
(204, 'Security', 106, 200000),
(205, 'Database', 108, 120000),
(206, 'Cloud Migration', 110, 250000);

-- 1. Display the employee names and salaries of employees whose salary is greater than 35,000.
select e_name,sal
from emp
where sal>35000;

-- 2. Find the second-highest salary from the Employee table.
select max(sal)
from emp
where sal < (select max(sal)
from emp);

-- 3. Display the department-wise total salary.
select e.sal,d.d_name
from emp as e
inner join dept as d
on e.dept_id = d.d_id;

-- 4. Find the departments having more than two employees.
select d.d_name,count(e.e_name) as total_emp
from dept as d
left join emp as e
on e.dept_id = d.d_id
group by d.d_id,d.d_name
having count(e.e_id) > 2;

-- 5. Display employee names along with their department names.
select e.e_name , d.d_name
from emp as e
inner join dept as d
on e.dept_id = d.d_id;

-- 6. Find employees who are earning more than the average salary of all employees.
select e_name ,sal 
from emp
where sal < 
(select  avg(sal)
from emp );

select avg(sal)
from emp;

-- Q7. Display employees who are not assigned to any project.
select e.e_name , p.p_name
from pro as p
left join emp as e
on e.e_id = p.e_id
where p.p_id is null;

-- Q8. Find the highest-paid employee in each department.
select e.sal as max_sal , e.e_name , d.d_name
from emp as e
inner join dept as d
on e.dept_id = d.d_id
where e.sal = (select max(e2.sal)
from emp as e2
    WHERE e2.dept_id = e.dept_id
); 

-- 9.Display employee names along with their manager names.
SELECT e.e_name AS employee_name,
       m.e_name AS manager_name
FROM emp AS e
LEFT JOIN emp AS m
ON e.m_id = m.e_id;

-- 10.Find the department name having the highest average salary.
SELECT d.d_name, AVG(e.sal) AS avg_salary
FROM emp AS e
INNER JOIN dept AS d
ON e.dept_id = d.d_id
GROUP BY d.d_id, d.d_name
ORDER BY avg_salary DESC
LIMIT 1;

CREATE TABLE student (
    s_id INT PRIMARY KEY,
    s_name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

INSERT INTO student (s_id, s_name, age, city)
VALUES
(1, 'Rahul', 21, 'Pune'),
(2, 'Priya', 22, 'Mumbai'),
(3, 'Amit', 20, 'Pune'),
(4, 'Sneha', 23, 'Nashik'),
(5, 'Karan', 21, 'Mumbai'),
(6, 'Neha', 22, 'Pune'),
(7, 'Rohan', 24, 'Delhi'),
(8, 'Pooja', 20, 'Nashik');

select * from student;

CREATE TABLE course (
    c_id INT PRIMARY KEY,
    c_name VARCHAR(50),
    fees INT
); 

INSERT INTO course (c_id, c_name, fees)
VALUES
(101, 'Python', 15000),
(102, 'Java', 20000),
(103, 'SQL', 10000),
(104, 'Web Development', 25000),
(105, 'Data Science', 30000),
(106, 'Cloud Computing', 35000);

select * from course;

CREATE TABLE enrollment (
    en_id INT PRIMARY KEY,
    s_id INT,
    c_id INT,
    marks INT,
    FOREIGN KEY (s_id) REFERENCES student(s_id),
    FOREIGN KEY (c_id) REFERENCES course(c_id)
);

INSERT INTO enrollment (en_id, s_id, c_id, marks)
VALUES
(1, 1, 101, 85),
(2, 2, 102, 90),
(3, 3, 103, 75),
(4, 4, 104, 88),
(5, 5, 101, 65),
(6, 6, 105, 92),
(7, 1, 103, 80),
(8, 7, 102, 70),
(9, 8, 104, 95);

select * from enrollment;

-- Q1. Display student names and ages of students who are older than 21.
select s_name,age
FROM student 
WHERE age > 21;

-- Q2. Find the second-highest course fee.
select max(fees)
from course
where fees < (
    select max(fees)
    from course
);

-- Q3. Display student names along with their course names.
SELECT s.s_name , c.c_name 
from student as s
INNER JOIN enrollment as e
on s.s_id = e.s_id
INNER JOIN course as c
on e.c_id = c.c_id;

-- Q4. Find the total number of students enrolled in each course.
select c.c_name,count(s.s_id) as total_Students
from student as s 
INNER JOIN enrollment as e
on s.s_id = e.s_id
INNER JOIN course as c
on e.c_id = c.c_id
GROUP BY c.c_name;

-- Q5. Display students who scored more than the average marks.
SELECT marks, s_id 
from enrollment 
where marks > (
    select avg(marks)
    from enrollment
);

SELECT avg(marks) from enrollment;

-- Q6. Find students who have enrolled in more than one course.
SELECT s.s_name, COUNT(e.c_id) AS total_courses
FROM student AS s
INNER JOIN enrollment AS e
ON s.s_id = e.s_id
GROUP BY s.s_id, s.s_name
HAVING COUNT(e.c_id) > 1;

-- Q7. Display the course name with the highest enrollment.

-- Q8. Find students who are not enrolled in any course.

-- Q9. Display student names and course names where marks are greater than 80.

-- Q10. Find students whose marks are greater than the average marks of their respective courses.