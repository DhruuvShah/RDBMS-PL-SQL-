/* Program 56: Write a PL/SQL block that retrieves the name of an employee from the emp table based
on a given employee ID. If the provided ID does not exist, the block should handle the
NO_DATA_FOUND exception and display a meaningful message like: "No employee found with the
given ID." */

CREATE TABLE emp (
    emp_id     NUMBER(10) PRIMARY KEY,
    emp_name   VARCHAR2(100),
    emp_salary NUMBER(10, 2),
    emp_dept   VARCHAR2(50)
);

INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (1, 'John', 50000, 'HR');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (2, 'Smith', 60000, 'Finance');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (3, 'Johnson', 55000, 'IT');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (4, 'Boby', 70000, 'Marketing');
select * from emp;

DECLARE
    v_name VARCHAR(30);
BEGIN
    SELECT emp_name INTO v_name FROM emp WHERE emp_id = 5;
EXCEPTION
    WHEN no_data_found THEN
        dbms_output.put_line('No employee found with given ID');
END;