
-- =====================================================
-- Repository: SQL for Data Analytics
-- Day: 07
-- Topic: GROUP BY and HAVING
-- Database: MySQL
-- Purpose: Group records and filter aggregated results
-- =====================================================


-- =========================================
-- PART 1: GROUP BY
-- =========================================


-- 1. Count employees in each department

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employee
GROUP BY department_id;


-- 2. Calculate average salary in each department

SELECT
    department_id,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY department_id;


-- 3. Calculate total salary in each department

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employee
GROUP BY department_id;


-- 4. Find minimum and maximum salary in each department

SELECT
    department_id,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee
GROUP BY department_id;


-- 5. Count employees in each city

SELECT
    city,
    COUNT(*) AS total_employees
FROM employee
GROUP BY city;


-- 6. Calculate average salary in each city

SELECT
    city,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY city;


-- 7. Count employees by gender

SELECT
    gender,
    COUNT(*) AS total_employees
FROM employee
GROUP BY gender;


-- 8. Calculate average age by gender

SELECT
    gender,
    ROUND(AVG(age), 2) AS average_age
FROM employee
GROUP BY gender;


-- =========================================
-- PART 2: GROUP BY WITH MULTIPLE COLUMNS
-- =========================================


-- 9. Count employees in each city and department

SELECT
    city,
    department_id,
    COUNT(*) AS total_employees
FROM employee
GROUP BY
    city,
    department_id;


-- 10. Calculate average salary by city and department

SELECT
    city,
    department_id,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY
    city,
    department_id;


-- =========================================
-- PART 3: GROUP BY WITH ORDER BY
-- =========================================


-- 11. Display departments by employee count
-- from highest to lowest

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employee
GROUP BY department_id
ORDER BY total_employees DESC;


-- 12. Display cities by average salary
-- from highest to lowest

SELECT
    city,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY city
ORDER BY average_salary DESC;


-- =========================================
-- PART 4: HAVING
-- =========================================


-- 13. Find departments having more than 5 employees

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employee
GROUP BY department_id
HAVING COUNT(*) > 5;


-- 14. Find departments with average salary
-- greater than 50000

SELECT
    department_id,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY department_id
HAVING AVG(salary) > 50000;


-- 15. Find cities having fewer than 10 employees

SELECT
    city,
    COUNT(*) AS total_employees
FROM employee
GROUP BY city
HAVING COUNT(*) < 10;


-- 16. Find departments where total salary
-- exceeds 200000

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employee
GROUP BY department_id
HAVING SUM(salary) > 200000;


-- =========================================
-- PART 5: WHERE AND HAVING TOGETHER
-- =========================================


-- 17. Find departments having more than 3 employees
-- whose salary is greater than 40000

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employee
WHERE salary > 40000
GROUP BY department_id
HAVING COUNT(*) > 3;


-- 18. Find cities where the average salary
-- of employees older than 25 exceeds 45000

SELECT
    city,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
WHERE age > 25
GROUP BY city
HAVING AVG(salary) > 45000;


-- 19. Find departments having at least 2 employees
-- and an average salary above 50000

SELECT
    department_id,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 2) AS average_salary
FROM employee
GROUP BY department_id
HAVING COUNT(*) >= 2
   AND AVG(salary) > 50000;


-- 20. Find cities with more than 2 employees
-- earning above 40000, sorted by employee count

SELECT
    city,
    COUNT(*) AS total_employees
FROM employee
WHERE salary > 40000
GROUP BY city
HAVING COUNT(*) > 2
ORDER BY total_employees;


-- =====================================================
-- END OF DAY 07
-- =====================================================
