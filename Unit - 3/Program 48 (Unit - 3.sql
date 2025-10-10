/* Program 48: Write a PL/SQL code block to create a procedure to take input number, double
the number and return using an OUT parameter. */

CREATE OR REPLACE PROCEDURE double_value (
    input_number  IN NUMBER,
    output_number OUT NUMBER
) AS
BEGIN
    output_number := input_number * 2;
    dbms_output.put_line('Double value is ' || output_number);
END;
/* Call processor */
DECLARE
    output_num NUMBER;
BEGIN
    double_value(5, output_num);
END;