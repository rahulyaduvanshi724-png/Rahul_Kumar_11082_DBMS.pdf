DROP TABLE IF EXISTS Salary_Transaction CASCADE;
DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(80) NOT NULL,
    basic_pay NUMERIC(10,2) NOT NULL CHECK (basic_pay >= 0),
    allowances NUMERIC(10,2) DEFAULT 0 CHECK (allowances >= 0),
    deductions NUMERIC(10,2) DEFAULT 0 CHECK (deductions >= 0)
);

CREATE TABLE Salary_Transaction (
    transaction_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES Employee(employee_id),
    salary_month DATE NOT NULL,
    basic_pay NUMERIC(10,2) NOT NULL,
    allowances NUMERIC(10,2) NOT NULL,
    deductions NUMERIC(10,2) NOT NULL,
    net_salary NUMERIC(10,2) NOT NULL,
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, salary_month)
);

INSERT INTO Employee VALUES
(1,'Aman Sharma','IT',30000,5000,2000),
(2,'Riya Verma','IT',35000,6000,2500),
(3,'Karan Singh','HR',28000,4000,1500);

CREATE OR REPLACE FUNCTION calculate_net_salary(
    p_basic NUMERIC,
    p_allowances NUMERIC,
    p_deductions NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_basic < 0 OR p_allowances < 0 OR p_deductions < 0 THEN
        RAISE EXCEPTION 'Salary components cannot be negative';
    END IF;

    RETURN p_basic + p_allowances - p_deductions;
END;
$$;

CREATE OR REPLACE PROCEDURE process_department_payroll(
    p_department VARCHAR,
    p_salary_month DATE
)
LANGUAGE plpgsql
AS $$
DECLARE
    emp RECORD;
    v_net NUMERIC(10,2);
BEGIN
    IF p_department IS NULL OR p_department = '' THEN
        RAISE EXCEPTION 'Department name is required';
    END IF;

    FOR emp IN
        SELECT * FROM Employee WHERE department = p_department
    LOOP
        v_net := calculate_net_salary(
            emp.basic_pay, emp.allowances, emp.deductions
        );

        INSERT INTO Salary_Transaction
        (employee_id, salary_month, basic_pay, allowances, deductions, net_salary)
        VALUES
        (emp.employee_id, DATE_TRUNC('month', p_salary_month)::DATE,
         emp.basic_pay, emp.allowances, emp.deductions, v_net)
        ON CONFLICT (employee_id, salary_month)
        DO UPDATE SET
            basic_pay = EXCLUDED.basic_pay,
            allowances = EXCLUDED.allowances,
            deductions = EXCLUDED.deductions,
            net_salary = EXCLUDED.net_salary,
            processed_at = CURRENT_TIMESTAMP;
    END LOOP;
END;
$$;

SELECT calculate_net_salary(30000, 5000, 2000) AS net_salary;

CALL process_department_payroll('IT', DATE '2026-12-01');
SELECT * FROM Salary_Transaction;

DO $$
DECLARE
    emp_cursor CURSOR FOR
        SELECT employee_id, employee_name FROM Employee;
    emp_row RECORD;
BEGIN
    OPEN emp_cursor;
    LOOP
        FETCH emp_cursor INTO emp_row;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE 'Employee: % - %',
            emp_row.employee_id, emp_row.employee_name;
    END LOOP;
    CLOSE emp_cursor;
END;
$$;
