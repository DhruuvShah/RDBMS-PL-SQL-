/* Program 28: Write a PL/SQL code block to calculate the Factorial of a Number. */

DECLARE
    num       NUMBER := 4;
    factorial NUMBER := 1;
BEGIN
    FOR i IN 1..num LOOP
        factorial := factorial * i;
    END LOOP;
    dbms_output.put_line('Factorail of '||num||' is '|| factorial);
END;