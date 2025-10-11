/* Program 58: Write a PL/SQL block that updates the emp_name for a specific employee in the
employees table. If a unique constraint violation occurs (e.g., setting a duplicate name), catch the
DUP_VAL_ON_INDEX exception and display an error message. Also, handle any unexpected errors
using the OTHERS exception handler. Set v_emp_id to 1001. */

CREATE TABLE emp (
    emp_id     NUMBER(10) PRIMARY KEY,
    emp_name   VARCHAR2(100) UNIQUE,
    emp_salary NUMBER(10, 2),
    emp_dept   VARCHAR2(50),
    dept_no    NUMBER(5)
);

INSERT INTO emp VALUES (1, 'John', 50000, 'HR', 10);
INSERT INTO emp VALUES (2, 'Smit', 60000, 'Finance',20);
INSERT INTO emp VALUES (3, 'Johnson', 55000, 'IT', 10);
INSERT INTO emp VALUES (4, 'Boby', 70000, 'Marketing', 30);
select * from emp;

DECLARE
    v_emp_id     emp.emp_id%TYPE := 1;
    v_new_name   emp.emp_name%TYPE := 'Smit';
BEGIN
    UPDATE emp
    SET emp_name = v_new_name
    WHERE emp_id = v_emp_id;
    dbms_output.put_line('Updated Successfully');
EXCEPTION
    WHEN dup_val_on_index THEN
        dbms_output.put_line('Error: Duplicate value "' || v_new_name || '" for employee name. The name must be unique.');
        ROLLBACK;
    WHEN OTHERS THEN
        dbms_output.put_line('Unexpected error: ' || sqlerrm);
        ROLLBACK;
END;