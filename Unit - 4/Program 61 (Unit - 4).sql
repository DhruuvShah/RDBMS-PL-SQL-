/* Program 61: Create a PL/SQL package named employee_pkg that includes the following components:

1. A procedure called add_employee that inserts a new employee into the employees table. Raises an
employee_exists exception if the employee ID already exists.
2. A procedure called show_employee that displays the employee’s name and salary for a given ID.
Raises employee_not_found if the ID doesn’t exist. */

CREATE TABLE emp (
    emp_id   NUMBER(5),
    emp_name VARCHAR(10),
    salary   NUMBER(10)
);

INSERT INTO emp VALUES (1,'John',10000);
select * from emp;

CREATE OR REPLACE PACKAGE emp_pkg IS
    PROCEDURE add_emp (
        p_empid   IN NUMBER,
        p_empname IN VARCHAR,
        p_salary  IN NUMBER
    );

    PROCEDURE show_emp (
        p_empid IN NUMBER
    );
END emp_pkg;

create or replace PACKAGE BODY emp_pkg IS

    PROCEDURE add_emp (
        p_empid   IN NUMBER,
        p_empname IN VARCHAR,
        p_salary  IN NUMBER
    ) IS
    BEGIN
        INSERT INTO emp (emp_id,emp_name,salary) VALUES ( p_empid,p_empname,p_salary );
        dbms_output.put_line('Employee Added: '|| p_empid|| ' already exists');
    END add_emp;
    
    PROCEDURE show_emp (
        p_empid IN NUMBER
    ) IS
        v_empname emp.emp_name%TYPE;
        v_salary  emp.salary%TYPE;
    BEGIN
        SELECT emp_name,salary INTO v_empname,v_salary FROM emp WHERE emp_id = p_empid;
        dbms_output.put_line('Employee ID: ' || p_empid);
        dbms_output.put_line('Employee Name: ' || v_empname);
        dbms_output.put_line('Salary: ' || v_salary);
    EXCEPTION
        WHEN no_data_found THEN
            dbms_output.put_line('Error: No employee found with ID: ' || p_empid);
    END show_emp;
END emp_pkg;

/* Invoking Package */
BEGIN
    emp_pkg.add_emp(1, 'John', 10000);
    emp_pkg.show_emp(1);
END;


