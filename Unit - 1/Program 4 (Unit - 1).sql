-- Program 4: Write a PL/SQL code block that takes input from the user.

DECLARE
    num1 NUMBER;
BEGIN
    num1 := &num1;
    dbms_output.put_line('My number is: '||num1);
END;