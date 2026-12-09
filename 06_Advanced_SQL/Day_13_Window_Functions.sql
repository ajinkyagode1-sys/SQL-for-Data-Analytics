
-- ============================================
-- Day 13: Window Functions
-- Tables: employee, department
-- ============================================


-- ============================================
-- SECTION 1: BASIC WINDOW FUNCTIONS
-- ============================================

-- 1. Assign a row number to each employee
-- based on salary (highest first)

SELECT
    emp_id,
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_num
FROM employee;


-- 2. Rank employees based on salary

SELECT
    emp_id,
    emp_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employee;


-- 3. Rank employees based on salary
-- without gaps in ranking

SELECT
    emp_id,
    emp_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_dense_rank
FROM employee;


-- 4. Compare ROW_NUMBER(), RANK() and DENSE_RANK()

SELECT
    emp_id,
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_num,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS dense_rank
FROM employee;


-- ============================================
-- SECTION 2: PARTITION BY
-- PARTITION BY divides rows into groups
-- but keeps individual rows in the result
-- ============================================

-- 5. Rank employees within each department

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS department_salary_rank
FROM employee;


-- 6. Assign row numbers within each department

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS department_row_num
FROM employee;


-- 7. Calculate average salary for each department
-- while displaying individual employees

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    ROUND(
        AVG(salary) OVER (
            PARTITION BY department_id
        ),
        2
    ) AS department_avg_salary
FROM employee;


-- 8. Calculate maximum salary in each department

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    MAX(salary) OVER (
        PARTITION BY department_id
    ) AS department_max_salary
FROM employee;


-- ============================================
-- SECTION 3: LAG() AND LEAD()
-- LAG accesses a previous row
-- LEAD accesses a following row
-- ============================================

-- 9. Compare each employee's salary
-- with the previous salary in sorted order

SELECT
    emp_id,
    emp_name,
    salary,
    LAG(salary) OVER (
        ORDER BY salary DESC
    ) AS previous_salary
FROM employee;


-- 10. Compare each employee's salary
-- with the next salary in sorted order

SELECT
    emp_id,
    emp_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY salary DESC
    ) AS next_salary
FROM employee;


-- 11. Calculate salary difference from previous row

SELECT
    emp_id,
    emp_name,
    salary,
    LAG(salary) OVER (
        ORDER BY salary DESC
    ) AS previous_salary,
    salary - LAG(salary) OVER (
        ORDER BY salary DESC
    ) AS salary_difference
FROM employee;


-- 12. Compare salary with previous employee
-- within the same department

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    LAG(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS previous_department_salary
FROM employee;


-- ============================================
-- SECTION 4: WINDOW AGGREGATE FUNCTIONS
-- ============================================

-- 13. Calculate running total of salaries

SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total_salary
FROM employee;


-- 14. Calculate running average salary

SELECT
    emp_id,
    emp_name,
    salary,
    ROUND(
        AVG(salary) OVER (
            ORDER BY emp_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS running_avg_salary
FROM employee;


-- 15. Calculate total salary of each department
-- without grouping individual employee rows

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    SUM(salary) OVER (
        PARTITION BY department_id
    ) AS department_total_salary
FROM employee;


-- ============================================
-- SECTION 5: WINDOW FUNCTIONS WITH JOINS
-- ============================================

-- 16. Display employee names, department names,
-- and salary rank within each department

SELECT
    e.emp_id,
    e.emp_name,
    d.department_name,
    e.salary,
    RANK() OVER (
        PARTITION BY e.department_id
        ORDER BY e.salary DESC
    ) AS department_salary_rank
FROM employee e
INNER JOIN department d
    ON e.department_id = d.department_id;


-- ============================================
-- SECTION 6: PRACTICAL BUSINESS QUERIES
-- ============================================

-- 17. Find the highest-paid employee
-- in each department

SELECT *
FROM (
    SELECT
        emp_id,
        emp_name,
        department_id,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC, emp_id
        ) AS row_num
    FROM employee
) AS ranked_employees
WHERE row_num = 1;


-- 18. Find the top 3 highest-paid employees
-- in each department (including salary ties)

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


-- 19. Identify employees earning more than
-- their department's average salary

SELECT *
FROM (
    SELECT
        emp_id,
        emp_name,
        department_id,
        salary,
        AVG(salary) OVER (
            PARTITION BY department_id
        ) AS department_avg_salary
    FROM employee
) AS employee_analysis
WHERE salary > department_avg_salary;


-- 20. Calculate each employee's percentage
-- contribution to department salary

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    ROUND(
        salary * 100.0 /
        SUM(salary) OVER (
            PARTITION BY department_id
        ),
        2
    ) AS department_salary_percentage
FROM employee;


-- ============================================
-- END OF DAY 13
-- ============================================
