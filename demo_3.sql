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
