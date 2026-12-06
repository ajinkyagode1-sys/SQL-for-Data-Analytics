
-- ============================================
-- Day 10: Subqueries, EXISTS and NOT EXISTS
-- Tables: employee, department
-- ============================================


-- ============================================
-- SECTION 1: SCALAR SUBQUERIES
-- A scalar subquery returns a single value.
-- ============================================

-- 1. Find employees earning more than
-- the average salary of all employees.

SELECT
    emp_name,
    salary
FROM employee
WHERE salary > (
    SELECT AVG(salary)
    FROM employee
);


-- 2. Find employees earning less than
-- the average salary of all employees.

SELECT
    emp_name,
    salary
FROM employee
WHERE salary < (
    SELECT AVG(salary)
    FROM employee
);


-- 3. Find the employee(s) earning the highest salary.

SELECT
    emp_name,
    salary
FROM employee
WHERE salary = (
    SELECT MAX(salary)
    FROM employee
);


-- 4. Find the second-highest distinct salary.

SELECT
    MAX(salary) AS second_highest_salary
FROM employee
WHERE salary < (
    SELECT MAX(salary)
    FROM employee
);


-- 5. Find employees earning more than
-- the average salary of their own department.

SELECT
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
);


-- ============================================
-- SECTION 2: SUBQUERIES WITH IN
-- IN checks whether a value matches any value
-- returned by the subquery.
-- ============================================

-- 6. Find employees working in departments
-- located in the department table.

SELECT
    emp_name,
    department_id
FROM employee
WHERE department_id IN (
    SELECT department_id
    FROM department
);


-- 7. Find employees belonging to departments
-- that have at least one employee earning above 50000.

SELECT
    emp_name,
    salary,
    department_id
FROM employee
WHERE department_id IN (
    SELECT department_id
    FROM employee
    WHERE salary > 50000
);


-- 8. Find employees working in departments
-- having an average salary above 40000.

SELECT
    emp_name,
    salary,
    department_id
FROM employee
WHERE department_id IN (
    SELECT department_id
    FROM employee
    GROUP BY department_id
    HAVING AVG(salary) > 40000
);


-- 9. Find employees working in cities
-- where at least one employee earns above 60000.

SELECT
    emp_name,
    city,
    salary
FROM employee
WHERE city IN (
    SELECT city
    FROM employee
    WHERE salary > 60000
);


-- 10. Find employees whose salary is equal to
-- the maximum salary in their department.

SELECT
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE e.salary IN (
    SELECT MAX(e2.salary)
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
);


-- ============================================
-- SECTION 3: CORRELATED SUBQUERIES
-- A correlated subquery refers to a column
-- from the outer query.
-- ============================================

-- 11. Find employees earning more than
-- their department's average salary.

SELECT
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
);


-- 12. Find employees earning the lowest salary
-- in their department.

SELECT
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE e.salary = (
    SELECT MIN(e2.salary)
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
);


-- 13. Find employees who have at least one colleague
-- in the same department earning more than them.

SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE EXISTS (
    SELECT 1
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
      AND e2.salary > e.salary
);


-- 14. Find employees who do not have
-- any colleague earning more than them
-- in the same department.

SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    e.department_id
FROM employee AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM employee AS e2
    WHERE e2.department_id = e.department_id
      AND e2.salary > e.salary
);


-- ============================================
-- SECTION 4: EXISTS
-- EXISTS checks whether the subquery
-- returns at least one row.
-- ============================================

-- 15. Find departments that have at least one employee.

SELECT
    d.department_id,
    d.department_name
FROM department AS d
WHERE EXISTS (
    SELECT 1
    FROM employee AS e
    WHERE e.department_id = d.department_id
);


-- 16. Find employees who have a matching
-- department record.

SELECT
    e.emp_id,
    e.emp_name,
    e.department_id
FROM employee AS e
WHERE EXISTS (
    SELECT 1
    FROM department AS d
    WHERE d.department_id = e.department_id
);


-- 17. Find departments having at least one employee
-- earning above 50000.

SELECT
    d.department_id,
    d.department_name
FROM department AS d
WHERE EXISTS (
    SELECT 1
    FROM employee AS e
    WHERE e.department_id = d.department_id
      AND e.salary > 50000
);


-- ============================================
-- SECTION 5: NOT EXISTS
-- NOT EXISTS checks whether the subquery
-- returns no rows.
-- ============================================

-- 18. Find departments that do not have any employees.

SELECT
    d.department_id,
    d.department_name
FROM department AS d
WHERE NOT EXISTS (
    SELECT 1
    FROM employee AS e
    WHERE e.department_id = d.department_id
);


-- 19. Find employees who do not have
-- a matching department record.

SELECT
    e.emp_id,
    e.emp_name,
    e.department_id
FROM employee AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM department AS d
    WHERE d.department_id = e.department_id
);


-- 20. Find cities where no employee
-- earns more than 70000.

SELECT DISTINCT
    e.city
FROM employee AS e
WHERE NOT EXISTS (
    SELECT 1
    FROM employee AS e2
    WHERE e2.city = e.city
      AND e2.salary > 70000
);


-- ============================================
-- END OF DAY 10
-- ============================================
