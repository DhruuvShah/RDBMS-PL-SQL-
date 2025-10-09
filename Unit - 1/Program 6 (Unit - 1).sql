-- Program 6: Write a PL/SQL code block to display number and a message using number and varchar datatype.

DECLARE
    num1    NUMBER := 20;
    message VARCHAR(100) := 'Initialization Complete';
BEGIN
    dbms_output.put_line(message);
    dbms_output.put_line('My number is: ' || num1);
END;