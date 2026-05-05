-- Employee Payroll Management System Database Schema for PostgreSQL

-- Create Employee Table
CREATE TABLE Employee (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    position VARCHAR(50)
);

-- Create Salary Table
-- Relationship: One employee has one salary record (emp_id is unique in this table)
CREATE TABLE Salary (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE NOT NULL REFERENCES Employee(emp_id) ON DELETE CASCADE,
    basic_salary DECIMAL(10, 2) NOT NULL,
    bonus DECIMAL(10, 2) DEFAULT 0,
    allowance DECIMAL(10, 2) DEFAULT 0
);

-- Create Deductions Table
-- Relationship: One employee can have multiple deductions
CREATE TABLE Deductions (
    deduction_id SERIAL PRIMARY KEY,
    emp_id INTEGER NOT NULL REFERENCES Employee(emp_id) ON DELETE CASCADE,
    tax DECIMAL(10, 2) DEFAULT 0,
    insurance DECIMAL(10, 2) DEFAULT 0
);