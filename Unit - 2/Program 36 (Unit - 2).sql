/* Program 36: The HRD manager has decided to raise the salary for all the employees
working as ‘programmers’ by 0.15. Write a PL/SQL block to accept employee number and
update the salary of that employee. Display appropriate message based on the existence of
the record in the employee table. */

CREATE TABLE employee (
    emp_id   NUMBER(5),
    emp_name VARCHAR(50),
    salary   NUMBER(10),
    job  VARCHAR(20)
);

insert into employee values (301, 'Jaspreet Baggha', 55000,'Programmer');
insert into employee values (302, 'Sangram Singh', 35000,'Analyst');
SELECT * FROM employee;

DECLARE
    num NUMBER(2);
BEGIN
    UPDATE employee
    SET
        salary = salary * 0.15
    WHERE
        job = 'Programmer';

    num := SQL%rowcount;
    dbms_output.put_line('Total Rows Affected ' || num);
END;

-- OR

DECLARE
    num NUMBER(2);
BEGIN
    UPDATE employees
    SET
        salary = salary * 0.15
    WHERE
        job = 'Programmers';

    num := SQL%rowcount;
    IF SQL%rowcount > 0 THEN
        dbms_output.put_line('Employees records modified successfully' || num);
    ELSE
        dbms_output.put_line('There are no Employees working as Programmers' || num);
    END IF;
END;