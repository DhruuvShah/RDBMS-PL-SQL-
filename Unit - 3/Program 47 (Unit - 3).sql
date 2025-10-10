/* Program 47: Write a PL/SQL code block to create a procedure for ‘hello world’. */

CREATE OR REPLACE PROCEDURE greetings IS
BEGIN
    dbms_output.put_line('Hello World!');
END;
/* Calling the procedure */
EXECUTE greetings;
/* OR */
BEGIN
    greetings;
END;
