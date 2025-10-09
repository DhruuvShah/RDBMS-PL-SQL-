-- Program 14: Write a PL/SQL code that takes employees details from the user (emp_id, emp_name, salary) and updating an existing employee record in the employees table.

DECLARE
    v_emp_id   employees.emp_id%TYPE;
    v_emp_name employees.emp_name%TYPE;
    v_salary   employees.salary%TYPE;
BEGIN
    v_emp_id := &enter_employee_id;
    v_emp_name := &enter_employee_name;
    v_salary := &enter_employee_salary;
    UPDATE employees
    SET
        emp_name = v_emp_name,
        salary = v_salary
    WHERE
        emp_id = v_emp_id;
    dbms_output.put_line('Employee record updated successfully: ' || v_emp_id);
END;