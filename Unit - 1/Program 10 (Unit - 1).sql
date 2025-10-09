-- Program 10: Write a PL/SQL code to retrieve salary from the employees table whose employee id is 2.

CREATE TABLE employees (
    emp_id   NUMBER,
    emp_name VARCHAR(30),
    salary   NUMBER
);

insert into employees values(1, 'Kiran', 10000);
insert into employees values(2, 'Manoj', 20000);
select * from employees;

select salary from employees where emp_id = 2;

DECLARE
    v_salary employees.salary%TYPE;
BEGIN
    SELECT
        salary
    INTO v_salary
    FROM
        employees
    WHERE
        emp_id = 2;

    dbms_output.put_line('Salary is: ' || v_salary);
END;