
-- ============================================
-- Day 12: CASE and Conditional Logic
-- Tables: employee, department
-- ============================================


-- ============================================
-- SECTION 1: BASIC CASE EXPRESSIONS
-- CASE checks conditions and returns a value
-- ============================================

-- 1. Categorize employees based on salary

SELECT
    emp_id,
    emp_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employee;


-- 2. Categorize employees based on age

SELECT
    emp_id,
    emp_name,
    age,
    CASE
        WHEN age < 25 THEN 'Young'
        WHEN age BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS age_category
FROM employee;


-- 3. Classify employees based on city

SELECT
    emp_name,
    city,
    CASE
        WHEN city = 'Pune' THEN 'Maharashtra'
        WHEN city = 'Mumbai' THEN 'Maharashtra'
        ELSE 'Other City'
    END AS city_category
FROM employee;


-- 4. Assign labels based on department_id

SELECT
    emp_name,
    department_id,
    CASE department_id
        WHEN 1 THEN 'Department 1'
        WHEN 2 THEN 'Department 2'
        WHEN 3 THEN 'Department 3'
        WHEN 4 THEN 'Department 4'
        ELSE 'Unknown Department'
    END AS department_category
FROM employee;


-- ============================================
-- SECTION 2: CASE WITH FILTERING AND SORTING
-- ============================================

-- 5. Display employees with a salary status

SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS salary_status
FROM employee;


-- 6. Sort employees by salary category

SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 1
        WHEN salary >= 40000 THEN 2
        ELSE 3
    END AS salary_sort_order
FROM employee
ORDER BY salary_sort_order;


-- 7. Show employees from Pune or Mumbai as
-- Maharashtra employees

SELECT
    emp_name,
    city,
    CASE
        WHEN city IN ('Pune', 'Mumbai')
            THEN 'Maharashtra'
        ELSE 'Other'
    END AS location_group
FROM employee
ORDER BY location_group, emp_name;


-- ============================================
-- SECTION 3: CONDITIONAL AGGREGATION
-- CASE can be used inside aggregate functions
-- ============================================

-- 8. Count employees in each salary category

SELECT
    COUNT(CASE
        WHEN salary >= 70000 THEN 1
    END) AS high_salary_employees,

    COUNT(CASE
        WHEN salary >= 40000 AND salary < 70000 THEN 1
    END) AS medium_salary_employees,

    COUNT(CASE
        WHEN salary < 40000 THEN 1
    END) AS low_salary_employees
FROM employee;


-- 9. Count employees from each city group

SELECT
    COUNT(CASE
        WHEN city IN ('Pune', 'Mumbai') THEN 1
    END) AS maharashtra_employees,

    COUNT(CASE
        WHEN city IN ('Delhi', 'Nagpur') THEN 1
    END) AS other_city_employees
FROM employee;


-- 10. Calculate total salary for each salary category

SELECT
    SUM(CASE
        WHEN salary >= 70000 THEN salary
        ELSE 0
    END) AS high_salary_total,

    SUM(CASE
        WHEN salary >= 40000 AND salary < 70000 THEN salary
        ELSE 0
    END) AS medium_salary_total,

    SUM(CASE
        WHEN salary < 40000 THEN salary
        ELSE 0
    END) AS low_salary_total
FROM employee;


-- 11. Count male and female employees

SELECT
    COUNT(CASE
        WHEN gender = 'Male' THEN 1
    END) AS male_employees,

    COUNT(CASE
        WHEN gender = 'Female' THEN 1
    END) AS female_employees
FROM employee;


-- ============================================
-- SECTION 4: CASE WITH GROUP BY
-- ============================================

-- 12. Count employees in each salary category

SELECT
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category,
    COUNT(*) AS employee_count
FROM employee
GROUP BY salary_category
ORDER BY employee_count DESC;


-- 13. Calculate average salary by salary category

SELECT
    CASE
        WHEN salary >= 70000 THEN 'High Salary'
        WHEN salary >= 40000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category,
    AVG(salary) AS average_salary
FROM employee
GROUP BY salary_category
ORDER BY average_salary DESC;


-- 14. Count employees by department and gender

SELECT
    department_id,
    COUNT(CASE
        WHEN gender = 'Male' THEN 1
    END) AS male_employees,
    COUNT(CASE
        WHEN gender = 'Female' THEN 1
    END) AS female_employees
FROM employee
GROUP BY department_id
ORDER BY department_id;


-- ============================================
-- SECTION 5: CASE WITH JOINS
-- ============================================

-- 15. Display department names with employee count category

SELECT
    d.department_name,
    COUNT(e.emp_id) AS employee_count,
    CASE
        WHEN COUNT(e.emp_id) >= 5 THEN 'Large Team'
        WHEN COUNT(e.emp_id) >= 2 THEN 'Medium Team'
        ELSE 'Small Team'
    END AS team_category
FROM department d
LEFT JOIN employee e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name
ORDER BY employee_count DESC;


-- 16. Categorize department average salary

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary,
    CASE
        WHEN AVG(e.salary) >= 70000 THEN 'High Average'
        WHEN AVG(e.salary) >= 40000 THEN 'Medium Average'
        ELSE 'Low Average'
    END AS salary_category
FROM department d
INNER JOIN employee e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name;


-- ============================================
-- SECTION 6: PRACTICAL BUSINESS QUERIES
-- ============================================

-- 17. Identify employees who joined before or
-- after 2020

SELECT
    emp_name,
    joining_date,
    CASE
        WHEN joining_date < '2020-01-01'
            THEN 'Joined Before 2020'
        ELSE 'Joined In or After 2020'
    END AS joining_category
FROM employee;


-- 18. Identify employees who meet a basic
-- age and salary condition

SELECT
    emp_name,
    age,
    salary,
    CASE
        WHEN age >= 25 AND salary >= 50000
            THEN 'Meets Both Conditions'
        WHEN age >= 25 OR salary >= 50000
            THEN 'Meets One Condition'
        ELSE 'Meets Neither Condition'
    END AS eligibility_status
FROM employee;


-- 19. Create a combined employee classification

SELECT
    emp_name,
    city,
    salary,
    CASE
        WHEN city = 'Pune' AND salary >= 50000
            THEN 'Pune - High Salary'
        WHEN city = 'Mumbai' AND salary >= 50000
            THEN 'Mumbai - High Salary'
        WHEN salary >= 50000
            THEN 'Other City - High Salary'
        ELSE 'Other Employees'
    END AS employee_segment
FROM employee;


-- 20. Summarize employees by department
-- and classify each department by average salary

SELECT
    d.department_name,
    COUNT(e.emp_id) AS total_employees,
    AVG(e.salary) AS average_salary,
    SUM(e.salary) AS total_salary,
    CASE
        WHEN AVG(e.salary) >= 70000 THEN 'High Paying'
        WHEN AVG(e.salary) >= 40000 THEN 'Medium Paying'
        ELSE 'Low Paying'
    END AS department_salary_category
FROM department d
LEFT JOIN employee e
    ON d.department_id = e.department_id
GROUP BY
    d.department_id,
    d.department_name
ORDER BY average_salary DESC;
