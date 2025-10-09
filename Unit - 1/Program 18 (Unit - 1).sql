-- Program 18: Write a PL/SQL code block that prompts the user to enter a PIN and checks if it matches a predefined correct PIN.

DECLARE
    entered_pin NUMBER;
    actual_pin  NUMBER := 1234;
BEGIN
    dbms_output.put_line('Enter your PIN');
    entered_pin := &1;
    IF entered_pin = actual_pin THEN
        dbms_output.put_line('Access Granted');
    ELSE
        dbms_output.put_line('Access Denied. INcorrect PIN.');
    END IF;
END;