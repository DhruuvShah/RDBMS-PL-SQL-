-- Program 11: Write a PL/SQL code that takes an employee ID from user and then retrieves the corresponding salary from the employees table.

DECLARE
    v_salary employees.salary%TYPE;
    v_empid  employees.emp_id%TYPE;
BEGIN
    v_empid := &v_empid;
    SELECT
        salary
    INTO v_salary
    FROM
        employees
    WHERE
        emp_id = v_empid;

    dbms_output.put_line('Salary is: ' || v_salary);
END;