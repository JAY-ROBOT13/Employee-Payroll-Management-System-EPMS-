-- ══════════════════════════════════════════════════
-- PayrollPro  —  PostgreSQL Schema
-- Database: jay_aman_sparsh_vibhuti_mayank_payroll
-- ══════════════════════════════════════════════════

-- 1. employees
CREATE TABLE IF NOT EXISTS employees (
  emp_id     SERIAL PRIMARY KEY,
  name       VARCHAR(100) NOT NULL,
  department VARCHAR(100) NOT NULL,
  position   VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. salaries  (one row per employee)
CREATE TABLE IF NOT EXISTS salaries (
  salary_id    SERIAL PRIMARY KEY,
  emp_id       INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
  basic_salary NUMERIC(12,2) NOT NULL DEFAULT 0,
  bonus        NUMERIC(12,2) NOT NULL DEFAULT 0,
  allowance    NUMERIC(12,2) NOT NULL DEFAULT 0,
  created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(emp_id)
);

-- 3. deductions  (one row per employee)
CREATE TABLE IF NOT EXISTS deductions (
  deduction_id SERIAL PRIMARY KEY,
  emp_id       INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
  tax          NUMERIC(12,2) NOT NULL DEFAULT 0,
  insurance    NUMERIC(12,2) NOT NULL DEFAULT 0,
  created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(emp_id)
);

-- 4. payroll_view  (auto-calculates net salary)
CREATE OR REPLACE VIEW payroll_view AS
SELECT
  e.emp_id,
  e.name,
  e.department,
  e.position,
  COALESCE(s.basic_salary, 0) AS basic_salary,
  COALESCE(s.bonus,        0) AS bonus,
  COALESCE(s.allowance,    0) AS allowance,
  COALESCE(d.tax,          0) AS tax,
  COALESCE(d.insurance,    0) AS insurance,
  (
    COALESCE(s.basic_salary,0) + COALESCE(s.bonus,0) + COALESCE(s.allowance,0)
    - COALESCE(d.tax,0) - COALESCE(d.insurance,0)
  ) AS net_salary
FROM employees e
LEFT JOIN salaries   s ON e.emp_id = s.emp_id
LEFT JOIN deductions d ON e.emp_id = d.emp_id;

-- ══════════════════════════════════════════════════
-- Seed Data  —  Jay, Aman, Sparsh, Vibhuti, Mayank
-- ══════════════════════════════════════════════════
INSERT INTO employees (name, department, position) VALUES
  ('Jay',     'Engineering', 'Senior Developer'),
  ('Aman',    'HR',          'HR Manager'),
  ('Sparsh',  'Finance',     'Accountant'),
  ('Vibhuti', 'Marketing',   'Brand Strategist'),
  ('Mayank',  'IT',          'System Administrator')
ON CONFLICT DO NOTHING;

INSERT INTO salaries (emp_id, basic_salary, bonus, allowance) VALUES
  (1, 85000, 10000, 5000),
  (2, 65000,  7000, 4000),
  (3, 70000,  8000, 3500),
  (4, 60000,  6000, 3000),
  (5, 75000,  9000, 4500)
ON CONFLICT DO NOTHING;

INSERT INTO deductions (emp_id, tax, insurance) VALUES
  (1, 12000, 3000),
  (2,  9000, 2500),
  (3, 10000, 2800),
  (4,  8500, 2200),
  (5, 11000, 3200)
ON CONFLICT DO NOTHING;