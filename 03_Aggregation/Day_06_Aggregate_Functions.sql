
-- =====================================================
-- Repository: SQL for Data Analytics
-- Day: 06
-- Topic: Aggregate Functions
-- Database: MySQL
-- Purpose: Summarize and analyze numerical data
-- =====================================================


-- =========================================
-- PART 1: COUNT()
-- =========================================


-- 1. Count total employee records

SELECT
    COUNT(*) AS total_employees
FROM employee;


-- 2. Count employee IDs

SELECT
    COUNT(emp_id) AS employee_id_count
FROM employee;


-- 3. Count employees with a recorded salary

SELECT
    COUNT(salary) AS employees_with_salary
FROM employee;


-- 4. Count employees from Pune

SELECT
    COUNT(*) AS pune_employees
FROM employee
WHERE city = 'Pune';


-- 5. Count unique employee cities

SELECT
    COUNT(DISTINCT city) AS unique_cities
FROM employee;


-- =========================================
-- PART 2: SUM()
-- =========================================


-- 6. Calculate total salary of all employees

SELECT
    SUM(salary) AS total_salary
FROM employee;


-- 7. Calculate total salary of employees
-- from department 1

SELECT
    SUM(salary) AS department_1_total_salary
FROM employee
WHERE department_id = 1;


-- 8. Calculate total salary of employees
-- from Pune

SELECT
    SUM(salary) AS pune_total_salary
FROM employee
WHERE city = 'Pune';


-- =========================================
-- PART 3: AVG()
-- =========================================


-- 9. Calculate average employee salary

SELECT
    AVG(salary) AS average_salary
FROM employee;


-- 10. Calculate average employee age

SELECT
    AVG(age) AS average_age
FROM employee;


-- 11. Calculate average salary of employees
-- from department 2

SELECT
    AVG(salary) AS department_2_average_salary
FROM employee
WHERE department_id = 2;


-- 12. Display average salary rounded to 2 decimal places

SELECT
    ROUND(AVG(salary), 2) AS average_salary
FROM employee;


-- =========================================
-- PART 4: MIN() AND MAX()
-- =========================================


-- 13. Find the minimum employee salary

SELECT
    MIN(salary) AS minimum_salary
FROM employee;


-- 14. Find the maximum employee salary

SELECT
    MAX(salary) AS maximum_salary
FROM employee;


-- 15. Find the youngest employee's age

SELECT
    MIN(age) AS youngest_age
FROM employee;


-- 16. Find the oldest employee's age

SELECT
    MAX(age) AS oldest_age
FROM employee;


-- 17. Find the earliest joining date

SELECT
    MIN(joining_date) AS earliest_joining_date
FROM employee;


-- 18. Find the latest joining date

SELECT
    MAX(joining_date) AS latest_joining_date
FROM employee;


-- =========================================
-- PART 5: COMBINING AGGREGATE FUNCTIONS
-- =========================================


-- 19. Calculate employee count, total salary,
-- average salary, minimum salary and maximum salary

SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee;


-- 20. Calculate salary statistics for employees
-- from Pune

SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee
WHERE city = 'Pune';


-- 21. Calculate salary statistics for employees
-- earning more than 40000

SELECT
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee
WHERE salary > 40000;


-- =====================================================
-- END OF DAY 06
-- =====================================================
