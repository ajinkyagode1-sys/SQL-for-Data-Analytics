
-- ============================================
-- Day 11: Common Table Expressions (CTEs)
-- Tables: employee, department
-- ============================================


-- ============================================
-- SECTION 1: BASIC CTEs
-- A CTE is a temporary named result set
-- that can be used within a single SQL statement.
-- ============================================

-- 1. Display all employees using a CTE.

WITH employee_cte AS (
    SELECT
        emp_id,
        emp_name,
        salary,
        department_id
    FROM employee
)
SELECT *
FROM employee_cte;


-- 2. Find employees earning above 40000
-- using a CTE.

WITH high_salary_employees AS (
    SELECT
        emp_id,
        emp_name,
        salary
    FROM employee
    WHERE salary > 40000
)
SELECT *
FROM high_salary_employees;


-- 3. Find employees earning more than
-- the overall average salary.

WITH average_salary AS (
    SELECT
        AVG(salary) AS avg_salary
    FROM employee
)
SELECT
    e.emp_name,
    e.salary
FROM employee AS e
CROSS JOIN average_salary AS a
WHERE e.salary > a.avg_salary;


-- 4. Find the highest-paid employee(s)
-- using a CTE.

WITH highest_salary AS (
    SELECT
        MAX(salary) AS max_salary
    FROM employee
)
SELECT
    e.emp_name,
    e.salary
FROM employee AS e
JOIN highest_salary AS h
    ON e.salary = h.max_salary;


-- ============================================
-- SECTION 2: CTEs WITH AGGREGATION
-- CTEs can store grouped and aggregated results.
-- ============================================

-- 5. Calculate the total number of employees
-- in each department.

WITH department_employee_count AS (
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    c.total_employees
FROM department_employee_count AS c
JOIN department AS d
    ON c.department_id = d.department_id;


-- 6. Find departments having an average salary
-- above 40000.

WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    ROUND(s.average_salary, 2) AS average_salary
FROM department_salary AS s
JOIN department AS d
    ON s.department_id = d.department_id
WHERE s.average_salary > 40000;


-- 7. Find the department with the highest
-- average salary.

WITH department_salary AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    ROUND(s.average_salary, 2) AS average_salary
FROM department_salary AS s
JOIN department AS d
    ON s.department_id = d.department_id
WHERE s.average_salary = (
    SELECT MAX(average_salary)
    FROM department_salary
);


-- 8. Find cities having more than 2 employees.

WITH city_employee_count AS (
    SELECT
        city,
        COUNT(*) AS total_employees
    FROM employee
    GROUP BY city
)
SELECT
    city,
    total_employees
FROM city_employee_count
WHERE total_employees > 2
ORDER BY total_employees DESC;


-- 9. Find departments where total salary
-- is above 100000.

WITH department_total_salary AS (
    SELECT
        department_id,
        SUM(salary) AS total_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    c.total_salary
FROM department_total_salary AS c
JOIN department AS d
    ON c.department_id = d.department_id
WHERE c.total_salary > 100000;


-- 10. Find the minimum and maximum salary
-- in each department.

WITH department_salary_summary AS (
    SELECT
        department_id,
        MIN(salary) AS minimum_salary,
        MAX(salary) AS maximum_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    s.minimum_salary,
    s.maximum_salary
FROM department_salary_summary AS s
JOIN department AS d
    ON s.department_id = d.department_id;


-- ============================================
-- SECTION 3: MULTIPLE CTEs
-- Multiple CTEs can be defined in one WITH clause.
-- Separate CTE definitions using commas.
-- ============================================

-- 11. Display each department's employee count
-- and average salary.

WITH department_count AS (
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employee
    GROUP BY department_id
),
department_average AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_name,
    c.total_employees,
    ROUND(a.average_salary, 2) AS average_salary
FROM department AS d
LEFT JOIN department_count AS c
    ON d.department_id = c.department_id
LEFT JOIN department_average AS a
    ON d.department_id = a.department_id;


-- 12. Find employees earning above
-- their department's average salary.

WITH department_average AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    e.emp_name,
    e.salary,
    d.department_name,
    ROUND(a.average_salary, 2) AS department_average
FROM employee AS e
JOIN department_average AS a
    ON e.department_id = a.department_id
JOIN department AS d
    ON e.department_id = d.department_id
WHERE e.salary > a.average_salary;


-- 13. Find departments having more than
-- 2 employees earning above 40000.

WITH high_salary_employees AS (
    SELECT
        department_id,
        emp_id
    FROM employee
    WHERE salary > 40000
),
department_count AS (
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM high_salary_employees
    GROUP BY department_id
)
SELECT
    d.department_name,
    c.total_employees
FROM department_count AS c
JOIN department AS d
    ON c.department_id = d.department_id
WHERE c.total_employees > 2;


-- 14. Find cities where average salary
-- is above the overall average salary.

WITH city_average AS (
    SELECT
        city,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY city
),
overall_average AS (
    SELECT
        AVG(salary) AS average_salary
    FROM employee
)
SELECT
    c.city,
    ROUND(c.average_salary, 2) AS city_average_salary
FROM city_average AS c
CROSS JOIN overall_average AS o
WHERE c.average_salary > o.average_salary;


-- 15. Find employees earning above 40000
-- and display their department's average salary.

WITH department_average AS (
    SELECT
        department_id,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY department_id
),
high_salary_employees AS (
    SELECT
        emp_id,
        emp_name,
        salary,
        department_id
    FROM employee
    WHERE salary > 40000
)
SELECT
    e.emp_name,
    e.salary,
    d.department_name,
    ROUND(a.average_salary, 2) AS department_average
FROM high_salary_employees AS e
JOIN department_average AS a
    ON e.department_id = a.department_id
JOIN department AS d
    ON e.department_id = d.department_id;


-- ============================================
-- SECTION 4: CTEs WITH JOINS AND FILTERING
-- CTEs can simplify queries involving multiple tables.
-- ============================================

-- 16. Display all departments, including those
-- that do not have any employees.

WITH department_employee_count AS (
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_id,
    d.department_name,
    COALESCE(c.total_employees, 0) AS total_employees
FROM department AS d
LEFT JOIN department_employee_count AS c
    ON d.department_id = c.department_id;


-- 17. Find departments that have no employees.

WITH department_employee_count AS (
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employee
    GROUP BY department_id
)
SELECT
    d.department_id,
    d.department_name
FROM department AS d
LEFT JOIN department_employee_count AS c
    ON d.department_id = c.department_id
WHERE c.department_id IS NULL;


-- 18. Find employees whose salary is higher
-- than the average salary of their city.

WITH city_average AS (
    SELECT
        city,
        AVG(salary) AS average_salary
    FROM employee
    GROUP BY city
)
SELECT
    e.emp_name,
    e.city,
    e.salary,
    ROUND(c.average_salary, 2) AS city_average_salary
FROM employee AS e
JOIN city_average AS c
    ON e.city = c.city
WHERE e.salary > c.average_salary;


-- ============================================
-- SECTION 5: PRACTICAL CTE PROBLEMS
-- ============================================

-- 19. Find the second-highest distinct salary
-- using a CTE.

WITH salary_list AS (
    SELECT DISTINCT
        salary
    FROM employee
    WHERE salary IS NOT NULL
)
SELECT
    MAX(salary) AS second_highest_salary
FROM salary_list
WHERE salary < (
    SELECT MAX(salary)
    FROM salary_list
);


-- 20. Find employees earning the highest salary
-- in each department using a CTE.

WITH department_max_salary AS (
    SELECT
        department_id,
        MAX(salary) AS maximum_salary
    FROM employee
    GROUP BY department_id
)
SELECT
    e.emp_name,
    e.salary,
    d.department_name
FROM employee AS e
JOIN department_max_salary AS m
    ON e.department_id = m.department_id
   AND e.salary = m.maximum_salary
JOIN department AS d
    ON e.department_id = d.department_id;


-- ============================================
-- END OF DAY 11
-- ============================================
