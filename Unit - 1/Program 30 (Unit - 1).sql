/* Program 30: Write a PL/SQL code block to print Multiplication Table for a Given Number. */

DECLARE
    num NUMBER := 5;
BEGIN
    FOR i IN 1..10 LOOP
        dbms_output.put_line(num|| ' * '|| i|| ' = '||(num * i));
    END LOOP;
END;