
-- =====================================================
-- Repository: SQL for Data Analytics
-- Day: 05
-- Topic: ORDER BY and LIMIT
-- Database: MySQL
-- Purpose: Sort and limit query results
-- =====================================================


-- =========================================
-- PART 1: ORDER BY
-- =========================================


-- 1. Display employees in ascending order of salary

SELECT *
FROM employee
ORDER BY salary ASC;


-- 2. Display employees in descending order of salary

SELECT *
FROM employee
ORDER BY salary DESC;


-- 3. Display employees in alphabetical order of names

SELECT *
FROM employee
ORDER BY emp_name ASC;


-- 4. Display employees from youngest to oldest

SELECT *
FROM employee
ORDER BY age ASC;


-- 5. Display employees from oldest to youngest

SELECT *
FROM employee
ORDER BY age DESC;


-- 6. Display employees from newest to oldest
-- based on joining date

SELECT *
FROM employee
ORDER BY joining_date DESC;


-- 7. Sort employees by department and then salary

SELECT *
FROM employee
ORDER BY
    department_id ASC,
    salary DESC;


-- 8. Sort employees by city alphabetically
-- and salary from highest to lowest within each city

SELECT *
FROM employee
ORDER BY
    city ASC,
    salary DESC;


-- =========================================
-- PART 2: LIMIT
-- =========================================


-- 9. Display the first 5 employee records

SELECT *
FROM employee
LIMIT 5;


-- 10. Display the 5 highest-paid employees

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 5;


-- 11. Display the 3 lowest-paid employees

SELECT *
FROM employee
ORDER BY salary ASC
LIMIT 3;


-- 12. Display the 5 youngest employees

SELECT *
FROM employee
ORDER BY age ASC
LIMIT 5;


-- 13. Display the 5 most recently joined employees

SELECT *
FROM employee
ORDER BY joining_date DESC
LIMIT 5;


-- =========================================
-- PART 3: LIMIT WITH OFFSET
-- =========================================


-- 14. Skip the first 5 records and display the next 5

SELECT *
FROM employee
LIMIT 5 OFFSET 5;


-- 15. Display records from the second page
-- assuming 10 records per page

SELECT *
FROM employee
LIMIT 10 OFFSET 10;


-- 16. Display the third highest salary record
-- Note: This returns the third row after sorting,
-- not necessarily the third distinct salary.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- =========================================
-- PART 4: PRACTICAL ANALYTICAL QUERIES
-- =========================================


-- 17. Find the highest-paid employee from Pune

SELECT *
FROM employee
WHERE city = 'Pune'
ORDER BY salary DESC
LIMIT 1;


-- 18. Find the 3 highest-paid employees
-- from department 2

SELECT *
FROM employee
WHERE department_id = 2
ORDER BY salary DESC
LIMIT 3;


-- 19. Find the 5 oldest employees
-- who earn more than 40000

SELECT *
FROM employee
WHERE salary > 40000
ORDER BY age DESC
LIMIT 5;


-- 20. Find the 3 most recently joined employees
-- from Delhi

SELECT *
FROM employee
WHERE city = 'Delhi'
ORDER BY joining_date DESC
LIMIT 3;


-- =====================================================
-- END OF DAY 05
-- =====================================================
