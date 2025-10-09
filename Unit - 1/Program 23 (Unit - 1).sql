/* Program 23: Write a PL/SQL code block to display 1 to 5 counter value using while loop. */

DECLARE
    i NUMBER := 1;
BEGIN
    WHILE i <= 5 LOOP
        dbms_output.put_line('Counter value: ' || i);
        i := i + 1;
    END LOOP;
END;