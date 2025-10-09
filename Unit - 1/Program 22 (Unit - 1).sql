/* Program 22: Create a simple loop such that a message is displayed when a loop exceeds a
particular value. */

DECLARE
    i NUMBER := 0;
BEGIN
    LOOP
        i := i + 2;
        dbms_output.put_line('Value of i = ' || i);
        EXIT WHEN i > 9;
    END LOOP;
    dbms_output.put_line('Loop Exited At ' || i);
END;