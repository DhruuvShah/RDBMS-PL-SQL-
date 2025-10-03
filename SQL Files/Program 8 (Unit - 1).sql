-- Program 8: Write a PL/SQL code block that takes two numbers as input from the user and displays their sum, multiplication, and division.

DECLARE
    num1            NUMBER;
    num2            NUMBER;
    sum_result      NUMBER;
    multiply_result NUMBER;
    division_result NUMBER;
BEGIN
    num1 := &num1;
    num2 := &num2;
    sum_result := num1 + num2;
    multiply_result := num1 * num2;
    division_result := num1 / num2;
    dbms_output.put_line('Sum: ' || sum_result);
    dbms_output.put_line('Multiplication: ' || multiply_result);
    dbms_output.put_line('Division: ' || division_result);
END;