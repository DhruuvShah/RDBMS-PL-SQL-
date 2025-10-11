/* Program 49: Write a PL/SQL code block to create a procedure to add employee details
(empid, name, salary) */

CREATE TABLE emp (
    emp_id     NUMBER(10) PRIMARY KEY,
    emp_name   VARCHAR2(100),
    emp_salary NUMBER(10, 2),
    emp_dept   VARCHAR2(50),
);

INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (1, 'John', 50000, 'HR');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (2, 'Smith', 60000, 'Finance');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (3, 'Johnson', 55000, 'IT');
INSERT INTO EMP (emp_id, emp_name, emp_salary, emp_dept) VALUES (4, 'Boby', 70000, 'Marketing');
select * from emp;

CREATE OR REPLACE PROCEDURE add_emp (
    p_emp_id     IN NUMBER,
    p_emp_name   IN VARCHAR,
    p_emp_salary IN NUMBER,
    p_emp_dept   IN VARCHAR
) IS
BEGIN
    INSERT INTO emp (emp_id,emp_name,emp_salary,emp_dept) VALUES (p_emp_id,p_emp_name,p_emp_salary,p_emp_dept);
    dbms_output.put_line('Data is inserted');
END;

/* Call Procedure */
BEGIN
    add_emp(5, 'Arthor', 75000, 'HR');
END;

