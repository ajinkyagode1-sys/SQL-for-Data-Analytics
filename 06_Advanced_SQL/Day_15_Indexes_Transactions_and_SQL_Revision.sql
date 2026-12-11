
-- ============================================
-- Day 15: Indexes, Transactions and SQL Revision
-- Tables: employee, department
-- Database: MySQL
-- ============================================


-- ============================================
-- SECTION 1: INDEXES
-- Indexes help improve data retrieval performance
-- ============================================

-- 1. Display existing indexes on employee table

SHOW INDEX FROM employee;


-- 2. Create an index on city

CREATE INDEX idx_employee_city
ON employee(city);


-- 3. Create an index on salary

CREATE INDEX idx_employee_salary
ON employee(salary);


-- 4. Create a composite index on department_id
-- and salary

CREATE INDEX idx_employee_department_salary
ON employee(department_id, salary);


-- 5. Check the indexes after creation

SHOW INDEX FROM employee;


-- 6. Use EXPLAIN to inspect a query execution plan

EXPLAIN
SELECT
    emp_id,
    emp_name,
    city
FROM employee
WHERE city = 'Pune';


-- 7. Inspect the execution plan for a
-- department and salary filter

EXPLAIN
SELECT
    emp_id,
    emp_name,
    department_id,
    salary
FROM employee
WHERE department_id = 2
  AND salary > 40000;


-- 8. Compare execution plans for queries
-- with and without a filter

EXPLAIN
SELECT *
FROM employee;

EXPLAIN
SELECT *
FROM employee
WHERE salary > 50000;


-- 9. Remove an index when it is no longer needed

-- Run this separately only when you want
-- to remove the city index.

-- DROP INDEX idx_employee_city ON employee;


-- ============================================
-- SECTION 2: TRANSACTIONS
-- Transactions help control database changes
-- ============================================

-- 10. Create a temporary table for safe
-- transaction practice

CREATE TEMPORARY TABLE employee_transaction_demo
ENGINE = InnoDB
AS
SELECT
    emp_id,
    emp_name,
    salary
FROM employee;


-- 11. Start a transaction and update salary
-- changes are not committed yet

START TRANSACTION;

UPDATE employee_transaction_demo
SET salary = salary + 1000
WHERE emp_id = (
    SELECT emp_id
    FROM employee
    ORDER BY emp_id
    LIMIT 1
);

-- Check the updated value inside transaction

SELECT *
FROM employee_transaction_demo
ORDER BY emp_id;


-- 12. Roll back the transaction

ROLLBACK;

-- Verify that the update was undone

SELECT *
FROM employee_transaction_demo
ORDER BY emp_id;


-- 13. Start another transaction and update salary

START TRANSACTION;

UPDATE employee_transaction_demo
SET salary = salary + 1000
WHERE emp_id = (
    SELECT emp_id
    FROM employee
    ORDER BY emp_id
    LIMIT 1
);

-- Permanently save the transaction changes
-- in this temporary table

COMMIT;


-- 14. Verify the committed change

SELECT *
FROM employee_transaction_demo
ORDER BY emp_id;


-- 15. Practice SAVEPOINT and ROLLBACK TO SAVEPOINT

START TRANSACTION;

UPDATE employee_transaction_demo
SET salary = salary + 500
WHERE emp_id = (
    SELECT emp_id
    FROM employee
    ORDER BY emp_id
    LIMIT 1
);

SAVEPOINT salary_update_1;

UPDATE employee_transaction_demo
SET salary = salary + 2000
WHERE emp_id = (
    SELECT emp_id
    FROM employee
    ORDER BY emp_id DESC
    LIMIT 1
);

-- Undo only the second update

ROLLBACK TO SAVEPOINT salary_update_1;

-- Save the remaining transaction changes

COMMIT;


-- 16. Verify the final transaction result

SELECT *
FROM employee_transaction_demo
ORDER BY emp_id;


-- 17. Remove the temporary practice table

DROP TEMPORARY TABLE employee_transaction_demo;


-- ============================================
-- SECTION 3: SQL REVISION
-- Combining previously learned SQL concepts
-- ============================================

-- 18. Find the top 3 highest-paid employees
-- in each department

SELECT *
FROM (
    SELECT
        emp_id,
        emp_name,
        department_id,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employee
) AS ranked_employees
WHERE salary_rank <= 3;


-- 19. Find departments having average salary
-- greater than the overall employee average

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(e.salary), 2) AS department_avg_salary
FROM department d
INNER JOIN employee e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name
HAVING AVG(e.salary) > (
    SELECT AVG(salary)
    FROM employee
);


-- 20. Find employees earning more than
-- their department's average salary using CTE

WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    e.emp_id,
    e.emp_name,
    e.department_id,
    e.salary,
    ROUND(ds.average_salary, 2) AS department_avg_salary
FROM employee e
INNER JOIN department_salary ds
    ON e.department_id = ds.department_id
WHERE e.salary > ds.average_salary;


-- 21. Categorize employees based on salary
-- and count employees in each category

SELECT
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category,
    COUNT(*) AS total_employees
FROM employee
GROUP BY salary_category
ORDER BY total_employees DESC;


-- 22. Find employees who joined in the year 2022

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE joining_date >= '2022-01-01'
  AND joining_date < '2023-01-01';


-- 23. Find departments with no employees

SELECT
    d.department_id,
    d.department_name
FROM department d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee e
    WHERE e.department_id = d.department_id
);


-- 24. Compare each employee's salary
-- with the previous employee in their department

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    LAG(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS previous_salary
FROM employee;


-- 25. Find employees whose salary is
-- greater than 50000 and display department name

SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    d.department_name
FROM employee e
INNER JOIN department d
    ON e.department_id = d.department_id
WHERE e.salary > 50000
ORDER BY e.salary DESC;


-- ============================================
-- END OF DAY 15
-- ============================================
