
-- ============================================
-- Day 16: SQL Add-on
-- String Functions, Advanced Window Functions
-- and MySQL Workarounds
-- Tables: employee, department
-- Database: MySQL
-- ============================================


-- ============================================
-- SECTION 1: STRING FUNCTIONS
-- ============================================

-- 1. Convert employee names to uppercase and lowercase

SELECT
    emp_name,
    UPPER(emp_name) AS uppercase_name,
    LOWER(emp_name) AS lowercase_name
FROM employee;


-- 2. Find the length of employee names

SELECT
    emp_name,
    LENGTH(emp_name) AS name_length_bytes,
    CHAR_LENGTH(emp_name) AS name_length_characters
FROM employee;


-- 3. Combine employee name and city

SELECT
    emp_id,
    CONCAT(emp_name, ' - ', city) AS employee_location
FROM employee;


-- 4. Remove extra spaces from employee names

SELECT
    emp_name,
    TRIM(emp_name) AS cleaned_name
FROM employee;


-- 5. Extract first and last characters of employee names

SELECT
    emp_name,
    LEFT(emp_name, 3) AS first_three_characters,
    RIGHT(emp_name, 3) AS last_three_characters
FROM employee;


-- 6. Extract part of employee names

SELECT
    emp_name,
    SUBSTRING(emp_name, 1, 4) AS name_prefix
FROM employee;


-- 7. Replace spaces in employee names with underscores

SELECT
    emp_name,
    REPLACE(emp_name, ' ', '_') AS modified_name
FROM employee;


-- ============================================
-- SECTION 2: ADVANCED WINDOW FUNCTIONS
-- ============================================

-- 8. Display the highest salary in each department
-- using FIRST_VALUE()

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    FIRST_VALUE(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary DESC, emp_id
    ) AS highest_department_salary
FROM employee;


-- 9. Display the lowest salary in each department
-- using LAST_VALUE()
-- The frame includes all rows in the department.

SELECT
    emp_id,
    emp_name,
    department_id,
    salary,
    LAST_VALUE(salary) OVER (
        PARTITION BY department_id
        ORDER BY salary ASC, emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS highest_department_salary
FROM employee;


-- 10. Calculate a running total using an explicit
-- window frame

SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_salary_total
FROM employee;


-- 11. Calculate a moving average of the current
-- and previous two employees by emp_id

SELECT
    emp_id,
    emp_name,
    salary,
    ROUND(
        AVG(salary) OVER (
            ORDER BY emp_id
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS moving_average_salary
FROM employee;


-- ============================================
-- SECTION 3: ADDITIONAL DATE FUNCTIONS
-- ============================================

-- 12. Display the current date

SELECT
    CURDATE() AS today_date;


-- 13. Find the date six months before today

SELECT
    CURDATE() AS today_date,
    DATE_SUB(
        CURDATE(),
        INTERVAL 6 MONTH
    ) AS date_six_months_ago;


-- 14. Find employees who joined in the last
-- 12 months

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE joining_date >= DATE_SUB(
    CURDATE(),
    INTERVAL 12 MONTH
)
AND joining_date <= CURDATE();


-- ============================================
-- SECTION 4: FULL OUTER JOIN WORKAROUND
-- MySQL does not directly support FULL OUTER JOIN.
-- LEFT JOIN + unmatched RIGHT-side records
-- can reproduce its result.
-- ============================================

-- 15. Display all employees and departments,
-- including unmatched records from both tables.

SELECT
    e.emp_id,
    e.emp_name,
    d.department_id,
    d.department_name
FROM employee e
LEFT JOIN department d
    ON e.department_id = d.department_id

UNION ALL

SELECT
    e.emp_id,
    e.emp_name,
    d.department_id,
    d.department_name
FROM department d
LEFT JOIN employee e
    ON d.department_id = e.department_id
WHERE e.emp_id IS NULL;


-- ============================================
-- END OF DAY 16
-- ============================================
