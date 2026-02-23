-- Drop existing tables (ignore errors if first run)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE payroll';
    EXECUTE IMMEDIATE 'DROP TABLE employees';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

-- Employees Table
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50) NOT NULL,
    department VARCHAR2(30),
    basic_salary NUMBER CHECK (basic_salary > 0)
);

-- Payroll Table
CREATE TABLE payroll (
    payroll_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    bonus NUMBER DEFAULT 0,
    deduction NUMBER DEFAULT 0,
    net_salary NUMBER,
    pay_date DATE DEFAULT SYSDATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);