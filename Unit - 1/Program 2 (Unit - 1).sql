-- Program 2: Write a PL/SQL code block to display “hello word” using variable.

DECLARE
    message VARCHAR2(100) := 'Hello World';
BEGIN
    dbms_output.put_line('My New Message is: ' ||message);
END;