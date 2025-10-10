/* Program 54: Write a PL/SQL block for function to calculate bonus based on salary. */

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

CREATE OR REPLACE FUNCTION bonus (
    p_salary IN NUMBER
) RETURN NUMBER IS
    v_bonus NUMBER;
BEGIN
    v_bonus := p_salary * 0.1;
    RETURN v_bonus;
END;

/* Calling Function */
select emp_id, emp_salary, bonus(emp_salary) as bonus from emp;
