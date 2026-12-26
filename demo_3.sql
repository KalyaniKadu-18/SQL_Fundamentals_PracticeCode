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
