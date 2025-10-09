/* Program 27: Write a PL/SQL block of code to display reverse numbers from 10 to 1. */

DECLARE BEGIN
    FOR my_number IN REVERSE 1..10 LOOP
        dbms_output.put_line('Value of number is ' || my_number);
    END LOOP;
END;