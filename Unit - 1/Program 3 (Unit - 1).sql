-- Program 3: Write a PL/SQL code block to print a number.

DECLARE
    num1 NUMBER (38) := 20;
BEGIN
    dbms_output.put_line('My Number is: ' ||num1);
END;