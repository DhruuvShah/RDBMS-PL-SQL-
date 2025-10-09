-- Program 17: Write a PL/SQL code block to checks if homework is complete and display an appropriate message.

DECLARE
    homework_status VARCHAR(10);
BEGIN
    homework_status := '&Enter_yes_or_no';
    IF homework_status = 'Yes' THEN
        dbms_output.put_line('Watch TV');
    ELSE
        dbms_output.put_line('Finish your homework');
    END IF;
END;

-- OR

DECLARE
    homework_status VARCHAR2(10);
    status          VARCHAR2(10);
BEGIN
    homework_status := '&Enter_yes_or_no';
    status := 'Yes';
    IF homework_status = status THEN
        dbms_output.put_line('Watch TV.');
    ELSE
        dbms_output.put_line('Finish your homework.');
    END IF;
END;