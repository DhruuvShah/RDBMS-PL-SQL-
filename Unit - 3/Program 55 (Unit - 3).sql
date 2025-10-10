/* Program 55: Write a PL/SQL function named calculate_bonus that takes an employee’s salary as
input and returns the bonus amount. The bonus percentage depends on the following salary
ranges:
 0.05 bonus for salary less than 30,000
 0.10 bonus for salary between 30,000 and 60,000
 0.20 bonus for salary greater than 60,000 */

CREATE OR REPLACE FUNCTION calculate_bonus (
    p_salary IN NUMBER
) RETURN NUMBER IS
    v_bonus NUMBER;
BEGIN
    IF p_salary < 30000 THEN
        v_bonus := p_salary * 0.05;
    ELSIF p_salary BETWEEN 30000 AND 60000 THEN
        v_bonus := p_salary * 0.10;
    ELSE
        v_bonus := p_salary * 0.20;
    END IF;
    RETURN v_bonus;
END;

/* Calling Function */
DECLARE
    v_salary NUMBER := &enter_salary;
    v_bonus  NUMBER;
BEGIN
    v_bonus := calculate_bonus(v_salary);
    dbms_output.put_line('The bonus for the salary '|| v_salary|| ' is: '|| v_bonus);
END;

