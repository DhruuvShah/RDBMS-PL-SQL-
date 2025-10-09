/* Program 29: PL/SQL code block that increases the salary of employees with employee IDs
ranging from 301 to 303 by 10% and logs the updated employee details. */

CREATE TABLE employee (
    emp_id   NUMBER(5),
    emp_name VARCHAR(50),
    salary   NUMBER(10)
);

insert into employee values (301, 'John Doe', 98241);
insert into employee values (302, 'Jan Smith', 7321);
insert into employee values (303, 'Bob Trumph', 9317);
insert into employee values (304, 'Sam Witwicky', 8000);
select * from employee;

DECLARE
    v_emp_id   employee.emp_id%TYPE;
    v_emp_name employee.emp_name%TYPE;
    v_salary   employee.salary%TYPE;
BEGIN
    FOR i IN 301..303 LOOP
        SELECT
            emp_id,
            emp_name,
            salary
        INTO
            v_emp_id,
            v_emp_name,
            v_salary
        FROM
            employee
        WHERE
            emp_id = i;

        v_salary := v_salary * 1.1;
        
        UPDATE employee
        SET
            salary = v_salary
        WHERE
            emp_id = v_emp_id;
        dbms_output.put_line('Updated salary for: '|| v_emp_name|| ' '|| v_salary);
    END LOOP;
END;