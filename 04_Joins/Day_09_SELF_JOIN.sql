
-- ============================================
-- Day 9: SELF JOIN
-- Topic: Joining a table with itself
-- Table: employee
-- ============================================


-- ============================================
-- SECTION 1: BASIC SELF JOIN
-- ============================================

-- 1. Find pairs of employees working in the same city.
-- Each employee pair appears only once.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.city
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.emp_id < e2.emp_id;


-- 2. Find pairs of employees working in the same department.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.emp_id < e2.emp_id;


-- 3. Find pairs of employees having the same gender
-- and working in the same city.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.gender,
    e1.city
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.gender = e2.gender
   AND e1.city = e2.city
WHERE e1.emp_id < e2.emp_id;


-- 4. Find employees working in the same department
-- but having different salaries.

SELECT
    e1.emp_name AS employee_1,
    e1.salary AS salary_1,
    e2.emp_name AS employee_2,
    e2.salary AS salary_2,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.emp_id < e2.emp_id
  AND e1.salary <> e2.salary;


-- ============================================
-- SECTION 2: SALARY COMPARISONS
-- ============================================

-- 5. Find employees earning more than other employees
-- in the same department.

SELECT
    e1.emp_name AS higher_paid_employee,
    e1.salary AS higher_salary,
    e2.emp_name AS lower_paid_employee,
    e2.salary AS lower_salary,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.salary > e2.salary;


-- 6. Find pairs of employees having the same salary.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.salary
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.salary = e2.salary
WHERE e1.emp_id < e2.emp_id;


-- 7. Find pairs of employees whose salary difference
-- is greater than 10000 in the same department.

SELECT
    e1.emp_name AS employee_1,
    e1.salary AS salary_1,
    e2.emp_name AS employee_2,
    e2.salary AS salary_2,
    ABS(e1.salary - e2.salary) AS salary_difference
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.emp_id < e2.emp_id
  AND ABS(e1.salary - e2.salary) > 10000;


-- 8. Find employees earning more than
-- at least one other employee in the same city.

SELECT DISTINCT
    e1.emp_id,
    e1.emp_name,
    e1.city,
    e1.salary
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.salary > e2.salary;


-- ============================================
-- SECTION 3: AGE AND JOINING DATE COMPARISONS
-- ============================================

-- 9. Find pairs of employees having the same age.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.age
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.age = e2.age
WHERE e1.emp_id < e2.emp_id;


-- 10. Find employees who joined earlier than
-- other employees in the same department.

SELECT
    e1.emp_name AS earlier_employee,
    e1.joining_date AS earlier_joining_date,
    e2.emp_name AS later_employee,
    e2.joining_date AS later_joining_date,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.joining_date < e2.joining_date;


-- 11. Find pairs of employees who joined
-- on the same date.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.joining_date
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.joining_date = e2.joining_date
WHERE e1.emp_id < e2.emp_id;


-- ============================================
-- SECTION 4: PRACTICAL SELF JOIN PROBLEMS
-- ============================================

-- 12. Find pairs of employees working in the same city
-- and earning above 40000.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.city,
    e1.salary AS salary_1,
    e2.salary AS salary_2
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.emp_id < e2.emp_id
  AND e1.salary > 40000
  AND e2.salary > 40000;


-- 13. Find employees working in the same department
-- and same city.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.department_id,
    e1.city
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
   AND e1.city = e2.city
WHERE e1.emp_id < e2.emp_id;


-- 14. Find pairs of employees where one employee
-- is older than the other in the same department.

SELECT
    e1.emp_name AS older_employee,
    e1.age AS older_age,
    e2.emp_name AS younger_employee,
    e2.age AS younger_age,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.age > e2.age;


-- 15. Find employees who joined after another employee
-- and earn a higher salary in the same department.

SELECT
    e1.emp_name AS later_joined_employee,
    e1.joining_date AS later_joining_date,
    e1.salary AS later_employee_salary,
    e2.emp_name AS earlier_joined_employee,
    e2.joining_date AS earlier_joining_date,
    e2.salary AS earlier_employee_salary
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.joining_date > e2.joining_date
  AND e1.salary > e2.salary;


-- 16. Count employee pairs in each city.

SELECT
    e1.city,
    COUNT(*) AS total_employee_pairs
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.emp_id < e2.emp_id
GROUP BY e1.city
ORDER BY total_employee_pairs DESC;


-- 17. Find pairs of employees in the same department
-- where both employees are older than 30.

SELECT
    e1.emp_name AS employee_1,
    e2.emp_name AS employee_2,
    e1.department_id,
    e1.age AS age_1,
    e2.age AS age_2
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.emp_id < e2.emp_id
  AND e1.age > 30
  AND e2.age > 30;


-- 18. Find pairs of employees in the same city
-- where the salary difference is at most 5000.

SELECT
    e1.emp_name AS employee_1,
    e1.salary AS salary_1,
    e2.emp_name AS employee_2,
    e2.salary AS salary_2,
    e1.city,
    ABS(e1.salary - e2.salary) AS salary_difference
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.emp_id < e2.emp_id
  AND ABS(e1.salary - e2.salary) <= 5000;


-- 19. Find employees who have at least one
-- colleague in the same department earning above 50000.

SELECT DISTINCT
    e1.emp_id,
    e1.emp_name,
    e1.department_id
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.department_id = e2.department_id
WHERE e1.emp_id <> e2.emp_id
  AND e2.salary > 50000;


-- 20. Find pairs of employees working in the same city
-- but belonging to different departments.

SELECT
    e1.emp_name AS employee_1,
    e1.department_id AS department_1,
    e2.emp_name AS employee_2,
    e2.department_id AS department_2,
    e1.city
FROM employee AS e1
INNER JOIN employee AS e2
    ON e1.city = e2.city
WHERE e1.emp_id < e2.emp_id
  AND e1.department_id <> e2.department_id;


-- ============================================
-- END OF DAY 9
-- ============================================
