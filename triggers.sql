CREATE OR REPLACE TRIGGER check_negative_salary
BEFORE INSERT ON payroll
FOR EACH ROW
BEGIN
    IF :NEW.net_salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Net salary cannot be negative');
    END IF;
END;
/