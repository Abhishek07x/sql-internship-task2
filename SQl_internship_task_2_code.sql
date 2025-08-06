-- SQL Developer Internship - Task 2: Data Insertion and Handling Nulls
-- Author: Abhishek Tiwari
-- Date: August 6, 2025
-- Objective: Practice inserting, updating, and deleting data with proper null handling

-- =====================================================
-- PART 1: CREATE SAMPLE TABLES FOR DEMONSTRATION
-- =====================================================

-- Create Employees table with various constraints
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary DECIMAL(10,2),
    department_id INT,
    manager_id INT
);

-- Create Departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget DECIMAL(12,2) DEFAULT 100000.00
);

-- Create Projects table with foreign key relationships
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE
);

-- =====================================================
-- PART 2: DATA INSERTION OPERATIONS
-- =====================================================

-- Insert departments first (parent table)
INSERT INTO departments (department_id, department_name, location, budget) VALUES
(1, 'Human Resources', 'New York', 250000.00),
(2, 'Information Technology', 'San Francisco', 500000.00),
(3, 'Marketing', 'Chicago', 300000.00),
(4, 'Finance', 'Boston', 400000.00);

-- Insert department with NULL location (demonstrating NULL handling)
INSERT INTO departments (department_id, department_name, location, budget) VALUES
(5, 'Research & Development', NULL, 600000.00);

-- Insert department using default budget
INSERT INTO departments (department_id, department_name, location) VALUES
(6, 'Customer Service', 'Miami');

-- Insert employees with complete data
INSERT INTO employees (employee_id, first_name, last_name, email, phone, hire_date, salary, department_id, manager_id) VALUES
(101, 'John', 'Doe', 'john.doe@company.com', '555-0101', '2023-01-15', 75000.00, 2, NULL),
(102, 'Jane', 'Smith', 'jane.smith@company.com', '555-0102', '2023-02-20', 68000.00, 1, 101),
(103, 'Mike', 'Johnson', 'mike.johnson@company.com', '555-0103', '2023-03-10', 82000.00, 2, 101),
(104, 'Sarah', 'Williams', 'sarah.williams@company.com', '555-0104', '2023-04-05', 72000.00, 3, NULL);

-- Insert employees with some NULL values
INSERT INTO employees (employee_id, first_name, last_name, email, phone, salary, department_id) VALUES
(105, 'David', 'Brown', 'david.brown@company.com', NULL, 65000.00, 4),
(106, 'Lisa', 'Davis', NULL, '555-0106', 78000.00, 2);

-- Insert employee using default hire_date
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, manager_id) VALUES
(107, 'Tom', 'Wilson', 'tom.wilson@company.com', 1, 102);

-- Insert partial values into specific columns only
INSERT INTO employees (employee_id, first_name, last_name, department_id) VALUES
(108, 'Anna', 'Taylor', 3);

-- Insert using SELECT statement (copying data)
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary)
SELECT 109, 'Robert', 'Jones', 'robert.jones@company.com', department_id, 70000.00
FROM departments 
WHERE department_name = 'Finance';

-- Insert projects
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, department_id) VALUES
(201, 'Website Redesign', '2024-01-01', '2024-06-30', 150000.00, 2),
(202, 'HR System Upgrade', '2024-02-15', NULL, 80000.00, 1),
(203, 'Marketing Campaign Q1', '2024-01-01', '2024-03-31', 120000.00, 3);

-- Insert project with NULL values
INSERT INTO projects (project_id, project_name, department_id) VALUES
(204, 'Data Analytics Initiative', 2);

-- =====================================================
-- PART 3: UPDATE OPERATIONS
-- =====================================================

-- Update single row
UPDATE employees 
SET salary = 80000.00 
WHERE employee_id = 105;

-- Update multiple rows with WHERE condition
UPDATE employees 
SET salary = salary * 1.05 
WHERE department_id = 2 AND salary IS NOT NULL;

-- Update with NULL value
UPDATE employees 
SET phone = NULL 
WHERE employee_id = 102;

-- Update using subquery
UPDATE employees 
SET manager_id = (SELECT employee_id FROM employees WHERE first_name = 'John' AND last_name = 'Doe')
WHERE department_id = 2 AND manager_id IS NULL;

-- Update multiple columns
UPDATE projects 
SET end_date = '2024-12-31', budget = 200000.00 
WHERE project_name = 'Data Analytics Initiative';

-- =====================================================
-- PART 4: DELETE OPERATIONS
-- =====================================================

-- Delete single row with specific condition
DELETE FROM employees 
WHERE employee_id = 108;

-- Delete multiple rows
DELETE FROM employees 
WHERE salary IS NULL AND hire_date < '2024-01-01';

-- Delete with subquery
DELETE FROM projects 
WHERE department_id IN (SELECT department_id FROM departments WHERE location IS NULL);

-- =====================================================
-- PART 5: NULL HANDLING DEMONSTRATIONS
-- =====================================================

-- Show records with NULL values
SELECT * FROM employees WHERE phone IS NULL;
SELECT * FROM employees WHERE email IS NULL;
SELECT * FROM projects WHERE end_date IS NULL;

-- Show records with NOT NULL values
SELECT * FROM employees WHERE salary IS NOT NULL;

-- Using COALESCE to handle NULLs
SELECT 
    employee_id,
    first_name,
    last_name,
    COALESCE(phone, 'No Phone') AS phone_display,
    COALESCE(email, 'No Email') AS email_display
FROM employees;

-- Using CASE statement for NULL handling
SELECT 
    employee_id,
    first_name,
    last_name,
    CASE 
        WHEN salary IS NULL THEN 'Salary Not Set'
        WHEN salary > 75000 THEN 'High Salary'
        ELSE 'Standard Salary'
    END AS salary_category
FROM employees;

-- =====================================================
-- PART 6: ADVANCED OPERATIONS
-- =====================================================

-- Insert with ON DUPLICATE KEY (MySQL specific) or similar logic
-- For SQLite, we use INSERT OR REPLACE
INSERT OR REPLACE INTO employees (employee_id, first_name, last_name, email, department_id) VALUES
(109, 'Robert', 'Jones Updated', 'robert.jones.updated@company.com', 4);

-- Demonstrate transaction with rollback capability
BEGIN TRANSACTION;

-- Insert test data
INSERT INTO employees (employee_id, first_name, last_name, department_id) VALUES
(999, 'Test', 'User', 1);

-- Show the inserted data
SELECT * FROM employees WHERE employee_id = 999;

-- Rollback the transaction
ROLLBACK;

-- Verify rollback worked
SELECT * FROM employees WHERE employee_id = 999;

-- =====================================================
-- PART 7: VERIFICATION QUERIES
-- =====================================================

-- Display all data to verify operations
SELECT 'DEPARTMENTS' as table_name;
SELECT * FROM departments ORDER BY department_id;

SELECT 'EMPLOYEES' as table_name;
SELECT * FROM employees ORDER BY employee_id;

SELECT 'PROJECTS' as table_name;
SELECT * FROM projects ORDER BY project_id;

-- Count records in each table
SELECT 
    'departments' as table_name, 
    COUNT(*) as record_count 
FROM departments
UNION ALL
SELECT 
    'employees' as table_name, 
    COUNT(*) as record_count 
FROM employees
UNION ALL
SELECT 
    'projects' as table_name, 
    COUNT(*) as record_count 
FROM projects;

-- Show NULL statistics
SELECT 
    'Employee Phone NULLs' as description,
    COUNT(*) as null_count
FROM employees 
WHERE phone IS NULL
UNION ALL
SELECT 
    'Employee Email NULLs' as description,
    COUNT(*) as null_count
FROM employees 
WHERE email IS NULL
UNION ALL
SELECT 
    'Project End Date NULLs' as description,
    COUNT(*) as null_count
FROM projects 
WHERE end_date IS NULL;

-- =====================================================
-- END OF TASK 2 SQL SCRIPT
-- =====================================================