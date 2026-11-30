
-- =====================================================
-- Repository: SQL for Data Analytics
-- Day: 04
-- Topic: LIKE, IN and BETWEEN
-- Database: MySQL
-- Purpose: Filter records using patterns and ranges
-- =====================================================


-- =========================================
-- PART 1: LIKE OPERATOR
-- =========================================


-- 1. Find employees whose names start with 'A'

SELECT *
FROM employee
WHERE emp_name LIKE 'A%';


-- 2. Find employees whose names end with 'a'

SELECT *
FROM employee
WHERE emp_name LIKE '%a';


-- 3. Find employees whose names contain 'an'

SELECT *
FROM employee
WHERE emp_name LIKE '%an%';


-- 4. Find employees whose names have 'a' as the second character

SELECT *
FROM employee
WHERE emp_name LIKE '_a%';


-- 5. Find employees whose names do not contain 'a'

SELECT *
FROM employee
WHERE emp_name NOT LIKE '%a%';


-- 6. Find employees whose names start with 'S' and end with 'a'

SELECT *
FROM employee
WHERE emp_name LIKE 'S%a';


-- =========================================
-- PART 2: IN OPERATOR
-- =========================================


-- 7. Find employees from Pune, Delhi or Mumbai

SELECT *
FROM employee
WHERE city IN ('Pune', 'Delhi', 'Mumbai');


-- 8. Find employees who belong to department 1, 2 or 3

SELECT *
FROM employee
WHERE department_id IN (1, 2, 3);


-- 9. Find employees who are not from Pune or Delhi

SELECT *
FROM employee
WHERE city NOT IN ('Pune', 'Delhi');


-- 10. Find employees whose salary is 30000, 40000 or 50000

SELECT *
FROM employee
WHERE salary IN (30000, 40000, 50000);


-- =========================================
-- PART 3: BETWEEN OPERATOR
-- =========================================


-- 11. Find employees whose salary is between 30000 and 60000

SELECT *
FROM employee
WHERE salary BETWEEN 30000 AND 60000;


-- 12. Find employees whose age is between 25 and 35

SELECT *
FROM employee
WHERE age BETWEEN 25 AND 35;


-- 13. Find employees who joined between
-- 1 January 2021 and 31 December 2022

SELECT *
FROM employee
WHERE joining_date BETWEEN '2021-01-01' AND '2022-12-31';


-- 14. Find employees whose salary is outside
-- the range of 30000 to 60000

SELECT *
FROM employee
WHERE salary NOT BETWEEN 30000 AND 60000;


-- =========================================
-- PART 4: COMBINED PRACTICAL QUERIES
-- =========================================


-- 15. Find employees from Pune or Delhi
-- whose salary is between 40000 and 70000

SELECT *
FROM employee
WHERE city IN ('Pune', 'Delhi')
  AND salary BETWEEN 40000 AND 70000;


-- 16. Find employees whose names start with 'A'
-- and belong to department 1 or 2

SELECT *
FROM employee
WHERE emp_name LIKE 'A%'
  AND department_id IN (1, 2);


-- 17. Find employees whose names contain 'a'
-- and whose age is between 25 and 35

SELECT *
FROM employee
WHERE emp_name LIKE '%a%'
  AND age BETWEEN 25 AND 35;


-- 18. Find employees who are not from Mumbai
-- and whose salary is not between 30000 and 50000

SELECT *
FROM employee
WHERE city NOT IN ('Mumbai')
  AND salary NOT BETWEEN 30000 AND 50000;


-- =====================================================
-- END OF DAY 04
-- =====================================================
