-- Useful Queries for Employee Payroll Management System

-- 1. View all employees with their salaries
SELECT e.emp_id, e.name, e.department, e.position, s.basic_salary, s.bonus, s.allowance
FROM Employee e
JOIN Salary s ON e.emp_id = s.emp_id;

-- 2. Calculate total deductions per employee
SELECT e.emp_id, e.name, SUM(d.tax + d.insurance) AS total_deductions
FROM Employee e
JOIN Deductions d ON e.emp_id = d.emp_id
GROUP BY e.emp_id, e.name;

-- 3. Calculate net pay per employee (basic_salary + bonus + allowance - total deductions)
SELECT e.emp_id, e.name,
       (s.basic_salary + s.bonus + s.allowance - COALESCE(ded.total_deductions, 0)) AS net_pay
FROM Employee e
JOIN Salary s ON e.emp_id = s.emp_id
LEFT JOIN (
    SELECT emp_id, SUM(tax + insurance) AS total_deductions
    FROM Deductions
    GROUP BY emp_id
) ded ON e.emp_id = ded.emp_id;

-- 4. Employees in a specific department
SELECT * FROM Employee WHERE department = 'IT';

-- 5. Total payroll cost
SELECT SUM(s.basic_salary + s.bonus + s.allowance) AS total_gross_pay
FROM Salary s;

-- 6. Employees with deductions above a certain amount
SELECT e.name, SUM(d.tax + d.insurance) AS total_deductions
FROM Employee e
JOIN Deductions d ON e.emp_id = d.emp_id
GROUP BY e.emp_id, e.name
HAVING SUM(d.tax + d.insurance) > 5000;