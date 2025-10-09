/* Program 26: Write a PL/SQL block of code to display first 1 to 10 numbers. */

DECLARE BEGIN
    FOR my_number IN 1..10 LOOP
        dbms_output.put_line('Value of number is ' || my_number);
    END LOOP;
END;