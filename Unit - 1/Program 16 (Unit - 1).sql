-- Program 16: Write a PL/SQL code block to check if two numbers are equal using variables.

DECLARE
    num1 NUMBER := 10;
    num2 NUMBER := 10;
BEGIN
    IF num1 = num2 THEN
        dbms_output.put_line('The number are equal');
    ELSE
        dbms_output.put_line('The number are not equal');
    END IF;
END;