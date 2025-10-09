-- Program 7: Write a PL/SQL code block for addition of two numbers.

DECLARE
    num1   NUMBER := 20;
    num2   NUMBER := 30;
    result NUMBER;
BEGIN
    result := num1 + num2;
    dbms_output.put_line('Addition of two number is: ' || result);
END;