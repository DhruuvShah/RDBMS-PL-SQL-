/* Program 35: The HRD manager has decided to raise the salary for all the employees by
0.15. Write a PL/SQL block to accept employee number and update the salary of that
employee. Display appropriate message based on the existence of the record in the
employee table. */

CREATE TABLE employee (
    emp_id   NUMBER(5),
    emp_name VARCHAR(50),
    salary   NUMBER(10),
);

insert into employee values (301, 'Jaspreet Baggha', 55000);
insert into employee values (302, 'Sangram Singh', 35000);
select * from employee;

DECLARE BEGIN
    UPDATE employee
    SET
        salary = salary * 0.15
    WHERE
        emp_id = &emp_id;
    IF SQL%found THEN
        dbms_output.put_line('Record Updated');
    ELSIF SQL%notfound THEN
        dbms_output.put_line('Record Not Updated');
    END IF;
END;


