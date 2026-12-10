
-- ============================================
-- Day 14: Date Functions, NULL Handling,
-- UNION and Views
-- Tables: employee, department
-- ============================================


-- ============================================
-- SECTION 1: DATE FUNCTIONS
-- ============================================

-- 1. Display current date and current date-time

SELECT
    CURRENT_DATE() AS current_date,
    NOW() AS current_datetime;


-- 2. Extract year, month and day from joining_date

SELECT
    emp_id,
    emp_name,
    joining_date,
    YEAR(joining_date) AS joining_year,
    MONTH(joining_date) AS joining_month,
    DAY(joining_date) AS joining_day
FROM employee;


-- 3. Extract month name and day name

SELECT
    emp_name,
    joining_date,
    MONTHNAME(joining_date) AS joining_month_name,
    DAYNAME(joining_date) AS joining_day_name
FROM employee;


-- 4. Find employees who joined in 2022

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE YEAR(joining_date) = 2022;


-- 5. Find employees who joined between
-- January 2020 and December 2022

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE joining_date >= '2020-01-01'
  AND joining_date < '2023-01-01';


-- 6. Calculate the number of days since
-- each employee joined

SELECT
    emp_id,
    emp_name,
    joining_date,
    DATEDIFF(
        CURRENT_DATE(),
        joining_date
    ) AS days_since_joining
FROM employee;


-- 7. Calculate years of service for employees

SELECT
    emp_id,
    emp_name,
    joining_date,
    TIMESTAMPDIFF(
        YEAR,
        joining_date,
        CURRENT_DATE()
    ) AS years_of_service
FROM employee;


-- 8. Add 6 months to each employee's joining date

SELECT
    emp_name,
    joining_date,
    DATE_ADD(
        joining_date,
        INTERVAL 6 MONTH
    ) AS date_after_6_months
FROM employee;


-- 9. Display joining dates in a formatted style

SELECT
    emp_name,
    joining_date,
    DATE_FORMAT(
        joining_date,
        '%d-%m-%Y'
    ) AS formatted_joining_date
FROM employee;


-- ============================================
-- SECTION 2: NULL HANDLING
-- ============================================

-- 10. Find employees whose joining_date is NULL

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE joining_date IS NULL;


-- 11. Find employees whose joining_date is NOT NULL

SELECT
    emp_id,
    emp_name,
    joining_date
FROM employee
WHERE joining_date IS NOT NULL;


-- 12. Replace NULL values in joining_date
-- with a default message

SELECT
    emp_id,
    emp_name,
    COALESCE(
        CAST(joining_date AS CHAR),
        'Date Not Available'
    ) AS joining_date
FROM employee;


-- 13. Replace NULL salary values with 0

SELECT
    emp_id,
    emp_name,
    IFNULL(salary, 0) AS salary
FROM employee;


-- 14. Count total employees and employees
-- with available joining dates

SELECT
    COUNT(*) AS total_employees,
    COUNT(joining_date) AS employees_with_joining_date,
    COUNT(*) - COUNT(joining_date) AS employees_without_joining_date
FROM employee;


-- ============================================
-- SECTION 3: UNION AND UNION ALL
-- ============================================

-- 15. Combine employee names from Pune
-- and Mumbai into one result

SELECT
    emp_name,
    city
FROM employee
WHERE city = 'Pune'

UNION

SELECT
    emp_name,
    city
FROM employee
WHERE city = 'Mumbai';


-- 16. Combine employee records from Pune
-- and Mumbai while retaining duplicates

SELECT
    emp_name,
    city
FROM employee
WHERE city = 'Pune'

UNION ALL

SELECT
    emp_name,
    city
FROM employee
WHERE city = 'Mumbai';


-- 17. Combine employee names from two
-- different salary categories

SELECT
    emp_name,
    'High Salary' AS salary_category
FROM employee
WHERE salary >= 70000

UNION ALL

SELECT
    emp_name,
    'Medium Salary' AS salary_category
FROM employee
WHERE salary >= 40000
  AND salary < 70000;


-- 18. Combine employee IDs and department IDs
-- into a single result

SELECT
    emp_id AS id,
    'Employee' AS record_type
FROM employee

UNION ALL

SELECT
    department_id AS id,
    'Department' AS record_type
FROM department;


-- ============================================
-- SECTION 4: VIEWS
-- ============================================

-- 19. Create a view for employees earning
-- more than 50000

CREATE OR REPLACE VIEW high_salary_employees AS
SELECT
    emp_id,
    emp_name,
    city,
    salary,
    department_id
FROM employee
WHERE salary > 50000;


-- 20. Retrieve data from the created view

SELECT *
FROM high_salary_employees;


-- 21. Create a view for department-wise
-- employee count and average salary

CREATE OR REPLACE VIEW department_summary AS
SELECT
    d.department_id,
    d.department_name,
    COUNT(e.emp_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM department d
LEFT JOIN employee e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- 22. Retrieve department summary

SELECT *
FROM department_summary;


-- 23. Retrieve employees from the view
-- who belong to Pune

SELECT *
FROM high_salary_employees
WHERE city = 'Pune';


-- 24. Display all views in the current database

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


-- 25. Remove the created views

DROP VIEW IF EXISTS high_salary_employees;

DROP VIEW IF EXISTS department_summary;


-- ============================================
-- END OF DAY 14
-- ============================================
