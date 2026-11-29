
-- =====================================================
-- Repository: SQL for Data Analytics
-- Day: 03
-- Topic: AND, OR and NOT
-- Database: MySQL
-- Purpose: Combine multiple filtering conditions
-- =====================================================


-- 1. Employees from Pune with salary greater than 50000

SELECT *
FROM employee
WHERE city = 'Pune'
  AND salary > 50000;


-- 2. Employees from Pune or Delhi

SELECT *
FROM employee
WHERE city = 'Pune'
   OR city = 'Delhi';


-- 3. Employees who are not from Mumbai

SELECT *
FROM employee
WHERE NOT city = 'Mumbai';


-- 4. Employees from Pune with age greater than 25

SELECT *
FROM employee
WHERE city = 'Pune'
  AND age > 25;


-- 5. Employees from Pune or employees earning more than 60000

SELECT *
FROM employee
WHERE city = 'Pune'
   OR salary > 60000;


-- 6. Employees from Pune with salary greater than 40000
-- and age less than 35

SELECT *
FROM employee
WHERE city = 'Pune'
  AND salary > 40000
  AND age < 35;


-- 7. Employees who are not from Pune or Delhi

SELECT *
FROM employee
WHERE city NOT IN ('Pune', 'Delhi');


-- 8. Employees who belong to department 1 or 2
-- and have salary greater than 45000

SELECT *
FROM employee
WHERE department_id IN (1, 2)
  AND salary > 45000;


-- 9. Employees from Pune or Delhi
-- whose salary is greater than 50000

SELECT *
FROM employee
WHERE (city = 'Pune' OR city = 'Delhi')
  AND salary > 50000;


-- 10. Employees from Pune or Delhi
-- whose age is less than 30

SELECT *
FROM employee
WHERE (city = 'Pune' OR city = 'Delhi')
  AND age < 30;


-- 11. Employees who are not from Pune
-- and whose salary is greater than or equal to 50000

SELECT *
FROM employee
WHERE NOT city = 'Pune'
  AND salary >= 50000;


-- 12. Employees who are either from Mumbai
-- or belong to department 3,
-- but are not earning less than 30000

SELECT *
FROM employee
WHERE (city = 'Mumbai' OR department_id = 3)
  AND NOT salary < 30000;


-- =====================================================
-- END OF DAY 03
-- =====================================================
