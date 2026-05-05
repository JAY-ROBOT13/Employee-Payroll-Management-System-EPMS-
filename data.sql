-- Sample Data for Employee Payroll Management System

-- Insert sample employees
INSERT INTO Employee (name, department, position) VALUES
('Jay', 'IT', 'Senior Developer'),
('Om', 'Finance', 'Financial Analyst'),
('Aman', 'HR', 'HR Manager'),
('Mayank', 'Operations', 'Operations Lead'),
('Vibhuti', 'Marketing', 'Marketing Specialist'),
('Sparsh', 'IT', 'Junior Developer'),
('Dhruv', 'Sales', 'Sales Executive');

-- Insert sample salaries (one per employee)
INSERT INTO Salary (emp_id, basic_salary, bonus, allowance) VALUES
(1, 75000.00, 8000.00, 3000.00),
(2, 65000.00, 6500.00, 2500.00),
(3, 70000.00, 7000.00, 2800.00),
(4, 68000.00, 6800.00, 2700.00),
(5, 60000.00, 5000.00, 2200.00),
(6, 50000.00, 4000.00, 1800.00),
(7, 55000.00, 4500.00, 2000.00);

-- Insert sample deductions (multiple per employee possible)
INSERT INTO Deductions (emp_id, tax, insurance) VALUES
(1, 7500.00, 1500.00),
(1, 3000.00, 600.00),
(2, 6500.00, 1300.00),
(3, 7000.00, 1400.00),
(4, 6800.00, 1360.00),
(5, 6000.00, 1200.00),
(6, 5000.00, 1000.00),
(7, 5500.00, 1100.00);