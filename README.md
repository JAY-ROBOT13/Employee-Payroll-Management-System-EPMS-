# Employee Payroll Management System (EPMS) - PostgreSQL

A DBMS-based Employee Payroll Management System using PostgreSQL.

## Database Schema

The system consists of three main tables:

- **Employee**: emp_id (Primary Key), name, department, position
- **Salary**: salary_id (Primary Key), emp_id (Foreign Key), basic_salary, bonus, allowance
- **Deductions**: deduction_id (Primary Key), emp_id (Foreign Key), tax, insurance

Relationships:
- One employee has one salary record
- One employee can have multiple deductions

## Setup

1. Install PostgreSQL and create a database (e.g., `epms_db`).
2. Run the schema: `psql -d epms_db -f schema.sql`
3. Insert sample data: `psql -d epms_db -f data.sql`
4. Run queries from `queries.sql` for reports.

## Files

- `schema.sql`: Database schema creation
- `data.sql`: Sample data inserts
- `queries.sql`: Useful SQL queries for payroll calculations and reports

## Usage

Connect to your PostgreSQL database and execute the SQL files in order. Use the queries for generating reports, calculating net pay, etc.