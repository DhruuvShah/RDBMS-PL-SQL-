/* Program 62: Create a PL/SQL package named emp_pkg that includes the following components:

1. A function called get_emp_salary that takes an employee ID (pempid) as input and returns the
corresponding employee's salary as a number.
2. A procedure called update_emp_salary that accepts an employee ID (pempid) and a new salary
(p_salary) as input parameters, and updates the salary of the specified employee in the employees
table. */

CREATE TABLE emp (
    emp_id   NUMBER(5),
    emp_name VARCHAR(10),
    salary   NUMBER(10)
);

INSERT INTO emp VALUES (1,'John',10000);
select * from emp;

CREATE OR REPLACE PACKAGE emp_pkg IS
    FUNCTION get_emp_salary (
        pempid IN NUMBER
    ) RETURN NUMBER;

    PROCEDURE update_emp_salary (
        pempid IN NUMBER,
        p_salary IN NUMBER
    );
END emp_pkg;

CREATE OR REPLACE PACKAGE BODY emp_pkg IS
    FUNCTION get_emp_salary (
        pempid IN NUMBER
    ) RETURN NUMBER IS
        v_salary NUMBER;
    BEGIN
        SELECT
            salary
        INTO v_salary
        FROM
            emp
        WHERE
            emp_id = pempid;

        RETURN v_salary;
    EXCEPTION
        WHEN no_data_found THEN
            raise_application_error(-20001, 'Employee not found');
    END get_emp_salary;

    PROCEDURE update_emp_salary (
        pempid IN NUMBER,
        p_salary IN NUMBER
    ) IS
    BEGIN
        UPDATE
            emp
        SET
            salary = p_salary
        WHERE
            emp_id = pempid;

        IF SQL%NOTFOUND THEN
            raise_application_error(-20002, 'Employee not found for update');
        END IF;
        
    END update_emp_salary;

END emp_pkg;

/* Calling Package (Method - 1) */
DECLARE
    emp_salary NUMBER;
BEGIN
    emp_salary := emp_pkg.get_emp_salary(1);
    dbms_output.put_line('Employee Salary: ' || emp_salary);
END;
/
/* Calling Package (Method - 2) */
SELECT emp_pkg.get_emp_salary(1) AS salary FROM dual;

