-- Program 15: Write a PL/SQL code block to check if two number is equal.

DECLARE BEGIN
    IF 10 = 10 THEN
        dbms_output.put_line('The numbers are equal');
    END IF;
END;