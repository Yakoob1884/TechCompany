CREATE DATABASE IF NOT EXISTS tech_company DEFAULT CHARACTER SET utf8;
USE tech_company;
DROP TABLE if exists employees;
DROP TABLE if exists departments;

CREATE TABLE departments(
    department_number INTEGER,
    department_name   VARCHAR(30),
    office_location   VARCHAR(30),
    PRIMARY KEY (department_number));

CREATE TABLE employees(
    employee_number   INTEGER,
    employee_name     VARCHAR(30),
    job_title         VARCHAR(30),
    manager_id        INTEGER,
    hire_date         DATE,
    salary            DECIMAL(10, 2),
    commission        DECIMAL(10, 2),
    department_number INTEGER,
    PRIMARY KEY (employee_number),
    FOREIGN KEY (department_number) REFERENCES departments (department_number));


INSERT INTO departments (department_number, department_name, office_location)
VALUES (10, 'ACCOUNTING', 'NEW YORK'),
       (20, 'RESEARCH', 'DALLAS'),
       (30, 'SALES', 'CHICAGO'),
       (40, 'OPERATIONS', 'BOSTON');


INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number)
VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20),
       (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30),
       (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30),
       (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20),
       (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30),
       (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30),
       (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10),
       (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20),
       (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, NULL),
       (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30),
       (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20),
       (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30),
       (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20),
       (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);



-- Single Table Assignments

-- 1. Find the employee number for employees named MARTIN.
SELECT employees.employee_number
FROM employees
WHERE employee_name = 'MARTIN';

-- 2. Find the employee(s) with a salary greater than 1500.
SELECT employee_name, employee_number, salary
FROM employees
WHERE salary > 1500;

-- 3. List the names of salesmen that earn more than 1300.
SELECT employees.employee_name, salary
FROM employees
WHERE salary > 1300;

-- 4. List the names of employees that are not salesmen.
SELECT employees.employee_name
FROM employees
WHERE job_title != 'SALESMAN';

-- 5. List the names of all clerks together with their salary with a deduction of 10%.
SELECT employees.employee_name, employees.salary, salary * 0.9 AS salary_deduction
FROM employees
WHERE job_title = 'CLERK';

-- 6. Find the name of employees hired before May 1981.
SELECT employees.employee_name, employees.hire_date
FROM employees
WHERE hire_date < '1981-05-01';

-- 7. List employees sorted by salary in descending order (i.e. highest salary first).
SELECT employees.employee_name, employees.salary
FROM employees
ORDER BY salary DESC;

-- 8. List departments sorted by location.
SELECT departments.office_location, department_name
FROM departments
ORDER BY office_location;

-- 9. Find name of the department located in New York.
SELECT departments.office_location, departments.department_name
FROM departments
WHERE office_location = 'NEW YORK';

-- 10. You have proven your worth at the company. Your colleague comes to you trying to remember what's-his-name. It starts with a J and ends with S. Can you help her?
SELECT employees.employee_name
FROM employees
WHERE employee_name LIKE 'J%S';

-- 11. Maybe that wasn't helpful. "Oh yeah, I remember now!" they say and tell you that he is a manager.
SELECT employees.employee_name, employees.job_title
FROM employees
WHERE employee_name LIKE 'J%S' AND job_title = 'MANAGER';

-- 12. How many employees are there in each department?
SELECT employees.job_title, COUNT(*) AS each_department
FROM employees
GROUP BY job_title;



-- Aggregate functions

-- 1. For the first assignment, take on the hat of a Data Analyst. You've been tasked to create a summary of interesting data.
-- Use MIN, MAX, AVG, SUM, ORDER BY, BETWEEN and more.


-- 2. List the number of employees.
SELECT COUNT(*)
FROM employees;

-- 3. List the sum of all salaries (excluding commission).
SELECT SUM(employees.salary) AS salary_sum
FROM employees;

-- 4. List the average salary for employees in department 20.
SELECT AVG(employees.salary) AS avg_salary_dep20
FROM employees
WHERE department_number = '20';

-- 5. List the unique job titles in the company.
SELECT DISTINCT job_title
FROM employees;

-- 6. List the number of employees in each department.
SELECT employees.department_number, COUNT(*) AS each_department
FROM employees
GROUP BY department_number;

-- 7. List in decreasing order the maximum salary in each department together with the department number.
SELECT department_number, MAX(employees.salary) AS max_salary
FROM employees
GROUP BY department_number
ORDER BY max_salary DESC;

-- 8. List total sum of salary and commission for all employees.
SELECT SUM(salary + commission ) AS total_salary_w_commission
FROM employees;



-- JOIN Assignments

-- 1. Create an INNER JOIN between employees and departments to get the department name for each employee. Show all columns.
SELECT
    employee_name AS employee,
    department_name AS department
FROM employees
INNER JOIN departments d on employees.department_number = d.department_number;

-- 2. Continue from the last task. Show two columns. The employee_name and their corresponding department_name. Oh, and can you sort them alphabetically (A-Z)?
SELECT
    employee_name AS employee,
    department_name AS department
FROM employees
INNER JOIN departments d on employees.department_number = d.department_number
ORDER BY employee_name;

-- 3. Now is the time to make a LEFT JOIN. Let's look at employee_name and department_name only. There is one more person this time who didn't show in the previous query. Who is it and why?
-- King is now present. He doesn't have a department assigned.
SELECT
    employee_name AS employee,
    department_name AS department
FROM employees
LEFT OUTER JOIN departments d on employees.department_number = d.department_number
ORDER BY employee_name;

-- 4. One department is missing. Which one and why?
SELECT
    departments.department_name,
    COUNT(employees.employee_number)
FROM employees
JOIN departments ON departments.department_number = employees.department_number
GROUP BY department_name;
-- Operation is not showing, as there is no employee assigned

-- 5. To get the missing department change the previous query to use a RIGHT JOIN.
SELECT
    departments.department_name,
    COUNT(employees.employee_number)
FROM departments
LEFT JOIN employees ON departments.department_number = employees.department_number
GROUP BY departments.department_name;

-- 6. SCOTT sends you this query and asks you to run it.
-- In order to assess whether it is information that SCOTT is privy to, you must first understand it.
-- Describe in technical terms what this query does:
SELECT *
FROM employees employee
JOIN employees manager ON employee.manager_id = manager.employee_number
ORDER BY employee.employee_name;

-- 7. Get two columns: employees and their managers.
SELECT
    employees.employee_name AS employee,
    employees.manager_id AS manager
FROM employees
LEFT JOIN employees m on employees.manager_id = m.manager_id
ORDER BY manager;


-- 8. Use the HAVING keyword (feel free to look it up) to show the departments with more than 3 employees.
-- The as number_of_employees is so that you can reference the value later on in the query:

SELECT
    employees.department_number,
    COUNT(employees.department_number) as number_of_employees
FROM employees
GROUP BY department_number
HAVING COUNT(employee_number) > 3;


-- 9. Subquery time! Select the name and salary of employees whose salary is above average:
SELECT
    employees.employee_name,
    employees.salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary;



-- Join Table (Many-to-many)

DROP TABLE if exists leaders;
DROP TABLE if exists employee_leaders;
-- 1.Create a new table called leaders and insert rows into it.
CREATE TABLE leaders (
    leader_id INT PRIMARY KEY,
    leader_name VARCHAR(250));

INSERT INTO leaders(leader_id, leader_name)
VALUES (1, 'BOBBY BROWN'),
       (2, 'KEVIN COZNER');


-- 2. Create a new table called employees_leaders that should link the employees and leaders tables.
-- This is called a join table.
-- It will enable you to create a many-to-many relationship between employees and leaders
-- (a leader can manage multiple employees and an employee can have multiple leaders).
CREATE TABLE employee_leaders (
    employee_number INT,
    leader_id INT,
    PRIMARY KEY (employee_number, leader_id),
    FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
    FOREIGN KEY (leader_id) REFERENCES leaders(leader_id));


-- 3. Create rows in employees_leaders that link employees to their respective leaders.
INSERT INTO employee_leaders(employee_number, leader_id)
VALUES (7369, 1),
       (7499, 2),
       (7521, 1),
       (7566, 1),
       (7654, 2),
       (7698, 1),
       (7782, 2),
       (7788, 2),
       (7839, 2),
       (7844, 1),
       (7876, 2),
       (7900, 1),
       (7902, 2),
       (7934, 1);


-- 4. Create a many-to-many query between employees and leaders.
-- It requires two JOIN statements.
-- First you select from employees, then you join with employees_leaders, and finally you join again with leaders.
SELECT
    employees.employee_number,
    employees.employee_name,
    leaders.leader_id,
    leaders.leader_name
FROM employees
JOIN employee_leaders el on employees.employee_number = el.employee_number
JOIN leaders on leaders.leader_id = el.leader_id ;

COMMIT;