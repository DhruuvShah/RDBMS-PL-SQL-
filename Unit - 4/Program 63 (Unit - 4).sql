/* Program 63: Create a transparent audit system (row-level trigger) for a table employees. The
system must keep track of the records that are being updated salary.

1. Executes AFTER an UPDATE on the salary column of the employees table.
2. For each updated row, it inserts the old and new salary, along with the employee ID and the
change date, into an audit_salary_changes table. */

CREATE TABLE employees (
    emp_id   NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    salary   NUMBER
);
SELECT * FROM employees;

CREATE TABLE audit_salary_changes (
    emp_id      NUMBER,
    old_salary  NUMBER,
    new_salary  NUMBER,
    change_date DATE
);
SELECT * FROM audit_salary_changes;

CREATE OR REPLACE TRIGGER salary_audit_trigger AFTER
    UPDATE OF salary ON employees
    FOR EACH ROW
BEGIN
    INSERT INTO audit_salary_changes (emp_id,old_salary,new_salary,change_date) VALUES (:old.emp_id,:old.salary,:new.salary,SYSDATE);
END;

INSERT INTO employees (emp_id,emp_name,salary) VALUES (1,'John',5000);
UPDATE employees SET salary = 5500 WHERE emp_id = 1;
SELECT * FROM audit_salary_changes;
