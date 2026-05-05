-- Create user and grant permissions for PayrollPro
CREATE USER payroll WITH PASSWORD 'jay123';
GRANT ALL PRIVILEGES ON DATABASE mydatabase TO payroll;
-- Grant permissions on schema public
GRANT ALL ON SCHEMA public TO payroll;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO payroll;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO payroll;