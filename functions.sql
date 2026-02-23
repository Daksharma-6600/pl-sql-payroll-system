CREATE OR REPLACE FUNCTION calculate_net_salary (
    p_basic NUMBER,
    p_bonus NUMBER,
    p_deduction NUMBER
) RETURN NUMBER
IS
    v_net NUMBER;
BEGIN
    v_net := p_basic + NVL(p_bonus, 0) - NVL(p_deduction, 0);
    RETURN v_net;
END;
/