/* Program 51: Write a PL/SQL code block to create a function named greetings that returns a
greeting message of type VARCHAR2. The function should return the message 'Hello, World! */

SET SERVEROUTPUT ON

CREATE OR REPLACE FUNCTION greetings RETURN VARCHAR2 IS
BEGIN
    RETURN 'Hello World!';
END;

/* Calling Function (Method - 1) */
SELECT greetings() FROM dual;

/* Calling Function (Method - 2) 
begin 
variable := function_name(parameter1, parameter2)
end; */

DECLARE
    v_greeting VARCHAR2(20);
BEGIN
    v_greeting := greetings();
    dbms_output.put_line(v_greeting);
END;