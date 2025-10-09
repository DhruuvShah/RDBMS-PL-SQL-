/* Program 24: Write a program using WHILE loop to update the salaries of the first 3 employees in the
employees table by adding 100 to their current salary. */

CREATE TABLE employee (
    emp_id   NUMBER(5),
    emp_name VARCHAR(20),
    salary   NUMBER(10)
);

insert into employee values(1, 'Maham', 50000);
insert into employee values(2, 'Soniya', 51000);
insert into employee values(3, 'Jiya', 52000);
insert into employee values(4, 'Puja', 53000);
select * from employee;


DECLARE
    v_counter NUMBER := &enter_emp_id;
BEGIN
    WHILE v_counter < 4 LOOP
        UPDATE employees
        SET
            salary = salary + 100
        WHERE
            emp_id = v_counter;
        dbms_output.put_line('Salary is updated for employee id: ' || v_counter);
        v_counter := v_counter + 1;
    END LOOP;
END;

