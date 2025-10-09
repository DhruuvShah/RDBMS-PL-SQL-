-- Program 12: Write a PL/SQL code that takes an emp_id from the user and deletes the employee record from the employees table.

DECLARE
    v_empid employees.emp_id%TYPE;
BEGIN
    v_empid := &v_empid;
    DELETE FROM employees
    WHERE
        emp_id = v_empid;
    dbms_output.put_line('Data is deleted for: ' || v_empid);
END;

