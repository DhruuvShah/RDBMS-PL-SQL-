/* Program 52: Write a PL/SQL block to create a function named add_numbers that takes two
input parameters of type NUMBER and returns their sum */

CREATE OR REPLACE FUNCTION add_numbers (
    p_num1 IN NUMBER,
    p_num2 IN NUMBER
) RETURN NUMBER IS
BEGIN
    RETURN p_num1 + p_num2;
END;

/* Calling Function */
DECLARE
    v_sum NUMBER;
BEGIN
    v_sum := add_numbers(11, 33);
    dbms_output.put_line('The sum is: '||v_sum);
END;