/* Program 50: Write a PL/SQL code block to create a procedure to DELETE employee details. */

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

CREATE OR REPLACE PROCEDURE delete_emp (
    p_empid IN emp.emp_id%TYPE
) IS
BEGIN
    DELETE FROM emp
    WHERE
        emp_id = p_empid;

    IF SQL%rowcount = 0 THEN
        dbms_output.put_line('No employee found with ID ' || p_empid);
    ELSE
        COMMIT;
        dbms_output.put_line('Employee data deleted successfully!');
    END IF;
END;

/* Call Procedure */
BEGIN
    delete_emp(5);
END;

