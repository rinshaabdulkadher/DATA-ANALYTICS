# Module 1: RDBMS, Schema, Table Concepts & Data Types




# CREATE DATA DATASET :-

CREATE DATABASE company_db;
USE company_db;


# CREATE THE DEPARTMENTS TABLE:-

CREATE TABLE departments (
department_id  INT PRIMARY KEY,
department_name VARCHAR(50) NOT NULL,
location VARCHAR(50)
);


#CREATE  THE EMPLOYEES TABLE:-

CREATE TABLE employees (
employee_id  INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
hire_date   DATE,
salary DECIMAL(10,2),
department_id INT,
manager_id INT,
FOREIGN KEY(department_id) REFERENCES departments(department_id)
);


# CREATE THE SALES TABLE:-

CREATE TABLE sales (
sale_id INT PRIMARY KEY,
employee_id  INT,
sale_date  DATE,
product_name  VARCHAR(50),
amount  DECIMAL(10,2),
FOREIGN KEY  (employee_id)  REFERENCES employees(employee_id)
);


#INSERT SAMPLE DATA:-

INSERT INTO departments VALUES
(1,'Sales','Bengaluru'),
(2,'Marketing','Mumbai'),
(3,'IT','Hyderabad'),
(4,'HR','Chennai');

INSERT INTO departments VALUES
(1, 'Sales', 'Bengaluru'),
(2, 'Marketing', 'Mumbai'),
(3, 'IT', 'Hyderabad'),
(4, 'HR', 'Chennai');

INSERT INTO employees VALUES
(101, 'Anil', 'Kumar', 'anil.kumar@corp.com', '2019-03-14', 55000, 1, NULL),
(102, 'Divya', 'Rao', 'divya.rao@corp.com', '2020-07-01', 55000, 1, 101),
(103, 'Rahul', 'Shah', 'rahul.shah@corp.com', '2018-01-22', 62000, 2, NULL),
(104, 'Meera', 'Nair', 'meera.nair@corp.com', '2021-11-05', 45000, 2, 103),
(105, 'Sanjay', 'Verma', 'sanjay.verma@corp.com', '2022-05-19', 51000, 3, NULL),
(106, 'Priya', 'Iyer', NULL, '2023-02-10', 47000, 3, 105),
(107, 'Arun', 'Das', 'arun.das@corp.com', '2024-01-15', 40000, 1, NULL);

INSERT INTO sales VALUES
(1001, 101, '2024-01-05', 'Laptop', 75000.00),
(1002, 102, '2024-01-08', 'Mouse', 500.00),
(1003, 103, '2024-01-10', 'Tablet', 32000.00),
(1004, 104, '2024-01-12', 'Monitor', 12000.00),
(1005, 101, '2024-02-01', 'Laptop', 78000.00),
(1006, 105, '2024-02-03', 'Keyboard', 250000.00),
(1007, 106, '2024-02-14', 'Monitor', 11500.00),
(1008, 102, '2024-03-01', 'Laptop', 76000.00);



#Module 2: SELECT, WHERE, ORDER BY




#1 SELECT - retrieving columns:-

SELECT * FROM employees;
select first_name,last_name,salary
from employees;


# 2 WHERE - filtering rows:-

select product_name,amount
from sales;

# employees earning more than 5000000
select first_name,last_name,salary
from employees
where salary > 50000;

# employees in department 1 and hired after 2019
select * from employees
where department_id =1
	and hire_date > '2019-12-31';
    
# Pattern match: names starting with 'A'
select first_name from employees
where first_name like 'a%';

# pattern match: names ending with a 
select first_name from employees
where first_name like '%a';

# Pattern match: names containing 'A'
select first name from employees
where first_name like '%a%';

# Multiple allowed values
SELECT * FROM sales
WHERE product_name IN ('Laptop', 'Tablet');


#.3 ORDER BY - sorting results


# highest paid emploees first
select first_name,last_name,salary
from employees
order by salary desc;

# sort by department then salary within department
select department_id,first_name,salary
from employees 
order by department_id  asc,salary desc;




#    Module 3: GROUP BY, HAVING



# 1 GROUP BY - aggregating rows

# Total salary cost and headcount per department
 SELECT department_id,
 COUNT(*) AS employee_count,
 SUM(salary) AS total_salary,
 AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;

# total sale amount per product
SELECT product_name, SUM(amount) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC;


#2 HAVING - filtering aggregated groups

# Departments whose average salary exceeds 48000
select department_id,AVG(salary) as avg_salary
from employees
GROUP BY department_id
HAVING AVG(salary)>48000;

# Products with total revenue above 20000
select product_name, SUM(amount) as total_revenue
from SALES 
GROUP BY PRODUCT_NAME
HAVING SUM(amount)>20000;




#   Module 4: INNER, LEFT, RIGHT, and FULL JOIN



#INNER JOIN

select e.first_name,e.last_name,d.department_name
from employees e
INNER JOIN departments d
	on e.department_id=d.department_id;
    
    
# LEFT JOIN

# All employees, with their sale details if a sale exists.
select e.first_name,e.last_name,s.sale_id
from employees e
LEFT JOIN sales s
	on e.employee_id= s.employee_id;
    
# Find employees with no recorded sales at all
SELECT e.employee_id, e.first_name,e.last_name
FROM employees e
LEFT JOIN sales s
 ON e.employee_id = s.employee_id
WHERE s.sale_id IS NULL;



    