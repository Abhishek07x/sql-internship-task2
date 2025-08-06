SQL Developer Internship - Task 2: Data Insertion and Handling Nulls

Task Overview:-
This repository contains the solution for Task 2 of the SQL Developer Internship program. The objective is to practice inserting, updating, and deleting data while properly handling NULL values in SQL databases.

Objectives:-
1. Practice DML operations (INSERT, UPDATE, DELETE)
2. Learn proper NULL value handling techniques
3. Understand database constraints and relationships
4. Implement data validation and integrity


Tools Used:-
Database: SQLite (compatible with DB Fiddle and SQLiteStudio)
SQL Standard: ANSI SQL with SQLite-specific extensions
Version Control: Git & GitHub

Repository Structure:-
sql-internship-task2/
├── Task2_Data_Insertion_and_Nulls.sql    # Main SQL script
├── README.md                              # This documentation
                          
Database Schema:-
The solution includes three interconnected tables:

1. departments

department_id (PRIMARY KEY)
department_name (NOT NULL)
location (allows NULL)
budget (DEFAULT: 100000.00)

2. employees

employee_id (PRIMARY KEY)
first_name, last_name (NOT NULL)
email (UNIQUE, allows NULL)
phone (allows NULL)
hire_date (DEFAULT: CURRENT_DATE)
salary, department_id, manager_id (allows NULL)

3. projects

project_id (PRIMARY KEY)
project_name (NOT NULL)
start_date, end_date (allows NULL)
budget, department_id (allows NULL)
Foreign Key: department_id → departments(department_id) with CASCADE DELETE

Key Features Implemented:-

1.Data Insertion Operations
(a) Complete data insertion with all field values
(b) Partial data insertion with NULL handling
(c) Default value usage for columns with defaults
(d) INSERT with SELECT statements
(e) Foreign key relationship handling

2.Update Operations
(a) Single row updates with WHERE conditions
(b) Multiple row updates using batch operations
(c) NULL value assignments
(d) Subquery-based updates
(e) Multi-column updates

3.Delete Operations
(a) Conditional deletion with WHERE clauses
(b) Multiple row deletion
(c) Subquery-based deletion
(d) CASCADEdeletion demonstration

4.NULL Handling Techniques
(a) IS NULL / IS NOT NULL comparisons
(b) COALESCE function for default values
(c) CASE statements for conditional logic
(d) NULL statistics and reporting


Expected Results:-
 After running the complete script, you should have:

 6 departments with varying NULL values
 8+ employees demonstrating different insertion scenarios
 3+ projects with foreign key relationships
 Clean data with proper constraint handling
 Verification queries showing data integrity

Key Learning Outcomes:-

(1) NULL vs Empty String vs Zero understanding
(2) Default constraints and their applications
(3) Foreign key relationships and CASCADE operations
(4) Transaction management with ROLLBACK capability
(5) Data integrity through proper constraint usage
(6) Advanced SQL techniques for real-world scenarios

Notes:-

(a) All SQL statements are ANSI SQL compliant
(b) Cross-platform compatibility (MySQL, PostgreSQL, SQLite)
(c) Production-ready code with proper error handling
(d) Well-commented for learning purposes
(e) Scalable design for future enhancements


Author
Abhishek Tiwari
SQL Developer Intern
Completed: August 6, 2025

Task Status: COMPLETED

