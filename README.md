# SQL for Data Analytics

## About This Repository

This repository contains my practical learning journey in **SQL for Data Analytics**, using MySQL.

It covers SQL fundamentals, filtering, aggregation, joins, subqueries, CTEs, advanced SQL concepts, and real-world Data Analytics problems.

The goal is to develop strong SQL skills for Data Analyst roles and build confidence in solving business problems using SQL.

## Learning Objectives

- Understand SQL fundamentals and relational databases.
- Retrieve and filter data using SQL queries.
- Perform aggregations and summarize business data.
- Combine data from multiple tables using JOINs.
- Use subqueries and nested SQL logic to solve business problems.
- Use CTEs to write readable and structured SQL queries.
- Apply conditional logic using CASE expressions.
- Use Window Functions for ranking and analytical calculations.
- Work with dates and handle missing values using SQL.
- Use String Functions for text manipulation and data cleaning.
- Combine query results and create reusable Views.
- Understand Indexes and improve query performance.
- Manage database changes using Transactions.
- Solve real-world Data Analytics problems.
- Prepare for SQL interviews and practical assessments.

## Tools & Technologies

- MySQL
- MySQL Workbench
- GitHub

## Repository Structure
```text
SQL-for-Data-Analytics/
│
├── 01_SQL_Basics/
│   ├── Day_01_SELECT_and_DISTINCT.sql
│   └── Day_02_WHERE_and_Operators.sql
│
├── 02_Filtering_and_Sorting/
│   ├── Day_03_AND_OR_NOT.sql
│   ├── Day_04_LIKE_IN_BETWEEN.sql
│   └── Day_05_ORDER_BY_and_LIMIT.sql
│
├── 03_Aggregation/
│   ├── Day_06_Aggregate_Functions.sql
│   └── Day_07_GROUP_BY_and_HAVING.sql
│
├── 04_Joins/
│   ├── Day_08_SQL_Joins.sql
│   └── Day_09_SELF_JOIN.sql
│
├── 05_Subqueries_and_CTEs/
│   ├── Day_10_Subqueries_EXISTS_NOT_EXISTS.sql
│   └── Day_11_COMMON_TABLE_EXPRESSIONS.sql
│
├── 06_Advanced_SQL/
│   ├── Day_12_CASE_and_Conditional_Logic.sql
│   ├── Day_13_Window_Functions.sql
│   ├── Day_14_Date_Functions_NULL_UNION_and_Views.sql
│   ├── Day_15_Indexes_Transactions_and_SQL_Revision.sql
│   └── Day_16_SQL_Add_On_String_Functions_and_Advanced_Windows.sql
│
├── 07_Interview_Practice/
│
├── 08_Real_World_Problems/
│
└── README.md
```

## Learning Roadmap & Progress

| Day    | Topic                                          | Status      |
| ------ | ---------------------------------------------- | ----------- |
| Day 1  | SELECT and DISTINCT                            | ✔ Completed |
| Day 2  | WHERE and Operators                            | ✔ Completed |
| Day 3  | AND, OR and NOT                                | ✔ Completed |
| Day 4  | LIKE, IN and BETWEEN                           | ✔ Completed |
| Day 5  | ORDER BY and LIMIT                             | ✔ Completed |
| Day 6  | Aggregate Functions                            | ✔ Completed |
| Day 7  | GROUP BY and HAVING                            | ✔ Completed |
| Day 8  | INNER, LEFT, RIGHT and CROSS JOIN              | ✔ Completed |
| Day 9  | SELF JOIN                                      | ✔ Completed |
| Day 10 | Subqueries, EXISTS and NOT EXISTS              | ✔ Completed |
| Day 11 | Common Table Expressions (CTEs)                | ✔ Completed |
| Day 12 | CASE and Conditional Logic                     | ✔ Completed |
| Day 13 | Window Functions                               | ✔ Completed |
| Day 14 | Date Functions, NULL Handling, UNION and Views | ✔ Completed |
| Day 15 | Indexes, Transactions and SQL Revision         | ✔ Completed |
| Day 16 | String Functions and Advanced SQL Add-ons     | ✔ Completed |

## Topics Covered

### SQL Basics

- SELECT
- DISTINCT
- WHERE
- Comparison Operators

### Filtering and Sorting

- AND, OR, NOT
- LIKE and NOT LIKE
- IN and NOT IN
- BETWEEN and NOT BETWEEN
- ORDER BY
- LIMIT and OFFSET

### Aggregation

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING

### Joins

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN
- SELF JOIN
- FULL OUTER JOIN workaround using LEFT JOIN, UNION ALL and unmatched records

### Subqueries

- Scalar Subqueries
- Multi-row Subqueries
- Correlated Subqueries
- IN and NOT IN
- EXISTS
- NOT EXISTS

### Common Table Expressions (CTEs)

- Basic CTEs
- CTEs with Aggregate Functions
- Multiple CTEs
- CTE Chaining
- CTEs with JOINs
- Practical Business Queries using CTEs

### CASE and Conditional Logic

- Simple CASE Expressions
- Searched CASE Expressions
- CASE with Filtering and Sorting
- Conditional Aggregation
- CASE with GROUP BY
- CASE with JOINs
- Practical Business Classifications

### Window Functions

- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- PARTITION BY
- LAG() and LEAD()
- FIRST_VALUE() and LAST_VALUE()
- Window Aggregate Functions
- Running Total and Running Average
- Moving Average
- Window Frames
- Department-wise Ranking
- Top N Employees Analysis
- Percentage Contribution Analysis

### Date Functions

- CURRENT_DATE()
- CURDATE()
- NOW()
- YEAR(), MONTH() and DAY()
- MONTHNAME() and DAYNAME()
- DATEDIFF()
- TIMESTAMPDIFF()
- DATE_ADD()
- DATE_SUB()
- DATE_FORMAT()

### String Functions

- UPPER() and LOWER()
- LENGTH() and CHAR_LENGTH()
- CONCAT()
- TRIM()
- LEFT() and RIGHT()
- SUBSTRING()
- REPLACE()

### NULL Handling

- IS NULL
- IS NOT NULL
- COALESCE()
- IFNULL()
- COUNT() with NULL Values

### UNION and UNION ALL

- Combining Results Using UNION
- Combining Results Using UNION ALL
- Understanding Duplicate Handling

### Views

- Creating Views
- CREATE OR REPLACE VIEW
- Retrieving Data from Views
- Using Views with Filtering
- SHOW FULL TABLES
- DROP VIEW

### Indexes

- Creating Indexes
- Single-Column Indexes
- Composite Indexes
- SHOW INDEX
- EXPLAIN
- Understanding Query Execution Plans
- Dropping Indexes

### Transactions

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT
- ROLLBACK TO SAVEPOINT
- ACID Properties

### SQL Revision

- Combining JOINs and Aggregations
- Subqueries and CTEs
- Conditional Aggregation using CASE
- Window Functions for Ranking
- Date-based Filtering
- Identifying Missing Records using NOT EXISTS
- Practical Business Analysis Queries

## Practical Applications

SQL is used to solve practical business problems such as:

- Employee and department analysis
- Salary and workforce analysis
- Customer segmentation
- Sales and revenue analysis
- Business performance reporting
- Data extraction and transformation
- Identifying missing and unmatched records
- Simplifying complex analytical queries
- Conditional data classification and reporting
- Ranking and comparing business performance
- Date-based business analysis
- Handling missing data
- Text manipulation and data cleaning
- Creating reusable analytical queries
- Improving query performance
- Managing database transactions

## Learning Approach

- Practice SQL queries topic by topic.
- Understand the logic behind every query.
- Solve practical Data Analytics problems.
- Improve query-writing and problem-solving skills.
- Prepare for SQL interviews and coding assessments.

## Goal

To develop strong SQL skills for a **Data Analyst role**, while building a foundation for further learning in Data Science.

---

**SQL Learning Completed | MySQL | Data Analytics**
