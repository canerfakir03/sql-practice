-- TABLE CREATION (DDL)
----------------------------------------------

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(30),
    manager_id INT,
    location_id INT
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(20),
    last_name VARCHAR(25),
    hire_date DATE,
    job_id VARCHAR(10),
    salary INT,
    commission_pct DECIMAL(5,2),
    manager_id INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- --------------------------------------
-- DATA INSERTION (DML)
-- --------------------------------------

INSERT INTO departments VALUES
(10, 'Yonetim', 200, 1700),
(20, 'Pazarlama', 201, 1800),
(50, 'Lojistik', 124, 1500),
(60, 'Bilgi Teknolojileri', 103, 1400),
(80, 'Satis', 149, 2500),
(90, 'Ust Yonetim', 100, 1700),
(110, 'Muhasebe', 205, 1700);

INSERT INTO employees VALUES
(100, 'Ahmet', 'Yilmaz', '1987-06-17', 'GM', 24000, NULL, NULL, 90),
(101, 'Ayse', 'Demir', '1989-09-21', 'GMY', 17000, NULL, 100, 90),
(102, 'Mehmet', 'Kaya', '1993-01-13', 'GMY', 17000, NULL, 100, 90),
(103, 'Ali', 'Celik', '1990-01-03', 'ITPROG', 9000, NULL, 102, 60),
(104, 'Zeynep', 'Sahin', '1991-05-21', 'ITPROG', 6000, NULL, 103, 60),
(149, 'Burcu', 'Koc', '2000-01-29', 'SATMAN', 10500, 0.20, 100, 80),
(174, 'Emre', 'Aydin', '1996-05-11', 'SATREP', 11000, 0.30, 149, 80),
(176, 'Can', 'Arslan', '1998-03-24', 'SATREP', 8600, 0.20, 149, 80),
(178, 'Elif', 'Kurt', '1999-05-24', 'SATREP', 7000, 0.15, 149, NULL),
(202, 'Fatma', 'Ozturk', '1997-08-17', 'PAZREP', 6000, NULL, 201, 20);

-- ------------------------------
-- BASIC QUERIES
-- ------------------------------

-- 1. Aggregate Functions:

SELECT 
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary,
    AVG(salary) AS average_salary
FROM employees;

-- 2. String Functions and Calculations:

SELECT 
    employee_id,
    UPPER(last_name) AS last_name_upper,
    LOWER(first_name) AS first_name_lower,
    ROUND(salary / 30) AS daily_wage
FROM employees;

-- 3. Filtering with WHERE, IN, LIKE:

SELECT 
    last_name, 
    department_id, 
    first_name
FROM employees
WHERE (department_id IN (80) OR first_name LIKE 'C%')
AND last_name LIKE '%r%';

-- 4. Conditional Filtering:

SELECT 
    last_name, 
    department_id, 
    salary 
FROM employees
WHERE department_id > 50 
AND salary > 12000;

-- 5. BETWEEN and ORDER BY:

SELECT 
    last_name, 
    salary 
FROM employees 
WHERE salary BETWEEN 6000 AND 11000
ORDER BY salary ASC;

-- 6. String Concatenation:

SELECT 
    first_name || ' ' || last_name || 
    ' has a monthly salary of ' || salary || ' dollars.' AS pay
FROM employees;

-- -----------
-- JOINS
--------------

-- 7. Employees with Department Names:

SELECT 
    e.first_name, 
    e.last_name, 
    d.department_name
FROM employees e
JOIN departments d 
ON e.department_id = d.department_id;

-- ----------------------------
-- CASE STATEMENT
-- ----------------------------

-- 8. Salary Classification:

SELECT 
    first_name,
    last_name,
    salary,
    CASE 
        WHEN salary > 15000 THEN 'High Salary'
        WHEN salary BETWEEN 8000 AND 15000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_level
FROM employees;

-- ----------------------
-- END OF FILE
