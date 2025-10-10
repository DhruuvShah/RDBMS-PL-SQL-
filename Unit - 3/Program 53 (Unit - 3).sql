/* Program 53: Write a PL/SQL block to create a function named square_number that takes one input
parameter of type NUMBER and returns the square of that number. */

CREATE OR REPLACE FUNCTION square_number (
    num IN NUMBER
) RETURN NUMBER IS
    result NUMBER;
BEGIN
    result := num * num;
    RETURN result;
END;

/* Calling Function */
DECLARE
    sq_value NUMBER;
BEGIN
    sq_value := square_number(27);
    dbms_output.put_line('Square number is: ' || sq_value);
END;