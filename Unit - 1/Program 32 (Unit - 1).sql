/* Program 30: Write a PL/SQL block that uses a WHILE loop to print the values of a from 1 to
6. When an equals 4, increment ‘a’ by 1 and print "GOTO statement is executed". */

DECLARE
    a NUMBER(2) := 1;
BEGIN
    << loopstart >> WHILE a < 6 LOOP
        IF a = 4 THEN
            a := a + 1;
            dbms_output.put_line('GOTO statement is executed');
            GOTO loopstart;
        END IF;
        dbms_output.put_line('Value of a: ' || a);
        a := a + 1;
    END LOOP;
END;