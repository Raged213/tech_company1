CREATE DATABASE IF NOT EXISTS tech_company DEFAULT CHARACTER SET utf8;
USE tech_company;
DROP TABLE if exists employees;
DROP TABLE if exists departments;

CREATE TABLE departments (
                             department_number INTEGER,
                             department_name VARCHAR(30),
                             office_location VARCHAR(30),
                             PRIMARY KEY (department_number)
);

CREATE TABLE employees (
                           employee_number INTEGER,
                           employee_name VARCHAR(30),
                           job_title VARCHAR(30),
                           manager_id INTEGER,
                           hire_date DATE,
                           salary DECIMAL(10,2),
                           commission DECIMAL(10,2),
                           department_number INTEGER,
                           PRIMARY KEY (employee_number),
                           FOREIGN KEY (department_number) REFERENCES departments(department_number)
);


INSERT INTO departments (department_number, department_name, office_location) VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO departments (department_number, department_name, office_location) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO departments (department_number, department_name, office_location) VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO departments (department_number, department_name, office_location) VALUES (40, 'OPERATIONS', 'BOSTON');

INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22',  1250, 500, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, NULL);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);

/*fidning name using employee name*/
SELECT * FROM employees WHERE employee_name = 'Martin';

/*fidning name using greater then */
SELECT * FROM employees where salary >= '1500';

/*List the names of salesmen that earn more than 1300.*/
SELECT employee_name FROM employees where job_title = 'SALESMAN' and salary > 1300;

/*List the names of employees that are not salesmen.*/
SELECT employee_name FROM employees WHERE job_title <> 'SALESMAN';

/*List the names of all clerks together with their salary with a deduction of 10%.*/
SELECT employee_name, salary, salary * 0.9 AS Salary_After_redution
FROM employees where job_title = 'Clerk';

/*Find the name of employees hired before May 1981.*/
SELECT employee_name, hire_date FROM employees WHERE hire_date < '1981-05-01';

/*List employees sorted by salary in descending order (i.e. highest salary first).*/
SELECT employee_name, salary FROM employees  ORDER BY salary desc;

/*List departments sorted by location.*/
SELECT department_name, office_location FROM departments ORDER BY office_location;

/*Find name of the department located in New York.*/
SELECT department_name FROM departments WHERE office_location = 'New York';

/*You have proven your worth at the company. Your colleague comes to you trying to remember what's-his-name. It starts with a J and ends with S. Can you help her?*/
SELECT employee_name FROM employees WHERE employee_name LIKE 'J%S';

/*Maybe that wasn't helpful. "Oh yeah, I remember now!" they say and tell you that he is a manager.*/
SELECT job_title, employee_name FROM employees WHERE job_title = 'manager' AND employee_name LIKE 'J%S';

/*How many employees are there in each department?*/
SELECT d.department_name, COUNT(e.employee_number) AS employee_count
FROM departments d
         LEFT JOIN employees e
                   ON d.department_number = e.department_number
GROUP BY d.department_name
ORDER BY employee_count DESC;

/*List the number of employees.*/
SELECT employee_number, employee_name FROM employees ORDER BY employee_number;

/*List the sum of all salaries (excluding commission).*/
SELECT SUM(salary) AS Total_Salary FROM employees;

/*List the average salary for employees in department 20.*/
SELECT AVG(salary) AS Avarge_Salary FROM employees WHERE department_number = 20;

/*List the unique job titles in the company.*/
SELECT job_title FROM employees ORDER BY job_title;

/*List the number of employees in each department*/
SELECT job_title, COUNT(*) AS Employee_COUNT FROM employees GROUP BY job_title ORDER BY Employee_COUNT DESC;

/*List in decreasing order the maximum salary in each department together with the department number.*/
SELECT job_title, COUNT(*) AS Employee_COUNT, SUM(salary) AS Total_Salary FROM employees GROUP BY job_title ORDER BY Total_Salary DESC;

/*List total sum of salary and commission for all employees.*/
SELECT SUM(salary + COALESCE(commission, 0)) AS total_compensation
FROM employees;

/*Create an INNER JOIN between employees and departments to get the department name for each employee. Show all columns.*/
SELECT e.employee_name, d.department_name
FROM employees e
         INNER JOIN departments d
                    ON e.department_number = d.department_number
ORDER BY e.employee_name ASC;

/*Now is the time to make a LEFT JOIN. Let's look at employee_name and department_name only. There is one more person this time who didn't show in the previous query. Who is it and why?*/
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d
                                                                     ON e.department_number = d.department_number
ORDER BY e.employee_name ASC;


/*Consider this query:
SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
JOIN departments
    ON departments.department_number = employees.department_number
GROUP BY department_name;*/

SELECT d.department_name,
       COUNT(e.employee_number) AS employee_count
FROM departments d
         LEFT JOIN employees e
                   ON d.department_number = e.department_number
GROUP BY d.department_name;

/*To get the missing department change the previous query to use a RIGHT JOIN.*/
SELECT d.department_name,
       COUNT(e.employee_number) AS employee_count
FROM employees e
         RIGHT JOIN departments d
                    ON d.department_number = e.department_number
GROUP BY d.department_name;

/*SCOTT sends you this query and asks you to run it. In order to assess whether it is information that SCOTT is privy to, you must first understand it. Describe in technical terms what this query does:*/
SELECT *
FROM employees employee
         JOIN employees manager
              ON employee.manager_id = manager.employee_number
ORDER BY employee.employee_name;

/*Get two columns: employees and their managers.*/
SELECT e.employee_name AS employee,
       m.employee_name AS manager
FROM employees e
         JOIN employees m
              ON e.manager_id = m.employee_number
ORDER BY e.employee_name;

/*Use the HAVING keyword (feel free to look it up) to show the departments with more than 3 employees. The as number_of_employees is so that you can reference the value later on in the quer*/
SELECT e.department_number,
       COUNT(e.department_number) AS number_of_employees
FROM employees e
GROUP BY e.department_number
HAVING number_of_employees > 3;

/*Subquery time! Select the name and salary of employees whose salary is above average: WHERE salary > (SELECT AVG(salary) FROM employees)*/
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;




COMMIT;