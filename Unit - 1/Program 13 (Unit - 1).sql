-- Program 13: Write a PL/SQL code that takes employees details from the user (emp_id, emp_name, salary) and inserts a new record into the employees table.

DECLARE
    v_empid  employees.emp_id%TYPE;
    v_ename  employees.emp_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    v_empid := &enter_empid;
    v_ename := '&Enter_ename';
    v_salary := &enter_salary;
    INSERT INTO employees VALUES ( v_empid,
                                   v_ename,
                                   v_salary );
    dbms_output.put_line('Data is inserted for emp_id:' || v_empid);
END;

select * from employees;