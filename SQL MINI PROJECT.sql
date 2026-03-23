Create database socks;
use socks;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    manager_name VARCHAR(50)
);

INSERT INTO departments (department_id, department_name, manager_name) VALUES
(1, 'Sales', 'Amit'),
(2, 'IT', 'Neha'),
(3, 'HR', 'Rohit'),
(4, 'Finance', 'Anjali');

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    salary INT,
    experience INT,
    rating INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO employees (emp_id, emp_name, department_id, salary, experience, rating) VALUES
(101, 'Rahul', 1, 50000, 3, 4),
(102, 'Priya', 2, 70000, 5, 5),
(103, 'Aman', 1, 45000, 2, 3),
(104, 'Sneha', 3, 40000, 4, 4),
(105, 'Vikas', 4, 65000, 6, 5),
(106, 'Ritu', 2, 72000, 7, 5),
(107, 'Karan', 3, 38000, 2, 3),
(108, 'Meena', 1, 52000, 4, 4),
(109, 'Arjun', 4, 60000, 5, 4),
(110, 'Pooja', 2, 75000, 6, 5);

select * from departments;

-- 1 Show all employees.
select * from employees;
desc employees;

-- 2 Show employees whose salary is greater than 60000.
select * from employees where salary > 60000;

-- 3 Show employees who work in the IT department.
SELECT emp_name, department_name
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
WHERE department_name = 'IT';

-- 4 Display employee name and department name using JOIN.
select department_name, emp_name from departments d join employees e
on d.department_id = e.department_id;

-- 5 Show employees sorted by salary (highest first).-- 
select * from employees
order by salary desc;

-- 6 Show employees with experience more than 4 years.
select * from employees 
where experience > 4;

-- 7 Find the average salary of employees.
select avg(salary) from employees;

-- 8 Find total employees in each department.
select department_name, count(*) as total_employees from departments d 
join employees e on d.department_id = e.department_id
group by department_name;

-- 9 Find the highest salary in the company.
select max(salary) from employees;

-- 10 Find average salary department wise.
select round( avg(salary),0) as avg_salary, department_name from departments d
join employees e on d.department_id = e.department_id
group by department_name;

-- 11 Find total salary expense per department.
select sum(salary) as total_salary, department_name from departments d
join employees e on d.department_id = e.department_id
group by department_name;

-- 12 Categorize employees based on rating using CASE statement (Excellent, Good, Average,Poor).

select emp_name, 
CASE 
when salary < 30000 then "low"
when salary < 40000 then "average"
when salary < 50000 then "good"
else "excellent"
end as employee_name from employees;

-- 13 Which department has the highest average salary?
select avg(salary) as avg_salary, department_name
 from departments d
join employees e on d.department_id = e.department_id
group by department_name
limit 1;

-- 14 Which employee has the highest salary?-- 
select * from employees
order by salary desc
limit 1;

select * from employees where salary
 = (select max(salary) from employees);
 
--  15 Which department has the maximum employees?
 SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
ORDER BY total_employees DESC
LIMIT 1;
