/* Program 57: Write a PL/SQL block that retrieves the employee name from the employees table based
on a given job_id. If multiple employees have the same job_id, the query should raise the
TOO_MANY_ROWS exception. Include proper exception handling to display a custom message when
this exception occurs. */

CREATE TABLE emp (
    emp_id     NUMBER(10) PRIMARY KEY,
    emp_name   VARCHAR2(100),
    emp_salary NUMBER(10, 2),
    emp_dept   VARCHAR2(50),
    dept_no number(5)
);

INSERT INTO emp VALUES (1, 'John', 50000, 'HR', 10);
INSERT INTO emp VALUES (2, 'Smith', 60000, 'Finance',20);
INSERT INTO emp VALUES (3, 'Johnson', 55000, 'IT', 10);
INSERT INTO emp VALUES (4, 'Boby', 70000, 'Marketing', 30);
select * from emp;

DECLARE
    v_name VARCHAR(30);
BEGIN
    SELECT emp_name INTO v_name FROM emp WHERE dept_no = 10;
EXCEPTION
    WHEN too_many_rows THEN
        dbms_output.put_line('Error trying to fetch too many rows');
END;
