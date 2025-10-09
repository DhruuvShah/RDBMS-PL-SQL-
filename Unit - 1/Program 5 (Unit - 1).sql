-- Program 5: Write a PL/SQL code block to dynamically accept a name input from the user.

DECLARE
    name varchar(100);
BEGIN
    name := '&name';
    dbms_output.put_line('My Name is: '||name);
END;