CREATE OR REPLACE PROCEDURE process_payroll (
    p_payroll_id NUMBER,
    p_emp_id NUMBER,
    p_bonus NUMBER,
    p_deduction NUMBER
)
IS
    v_basic NUMBER;
    v_net NUMBER;
BEGIN
    -- Fetch basic salary
    SELECT basic_salary INTO v_basic
    FROM employees
    WHERE emp_id = p_emp_id;

    -- Calculate net salary
    v_net := calculate_net_salary(v_basic, p_bonus, p_deduction);

    -- Insert payroll record
    INSERT INTO payroll (
        payroll_id,
        emp_id,
        bonus,
        deduction,
        net_salary
    )
    VALUES (
        p_payroll_id,
        p_emp_id,
        p_bonus,
        p_deduction,
        v_net
    );

    DBMS_OUTPUT.PUT_LINE('Payroll processed successfully.');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error occurred.');
END;
/