/* Program 43: The HRD manger has decided to raise the salary for all the employees in
department number 20 by 1000. Whenever any such raise is given to the employees, a record
for the same is maintained in the emp_raise table. It includes the employee number, the date
when the raise was given and the actual raise. Write a PL/SQL block to update the salary of
each employees and insert a record in the emp_raise table. */

CREATE TABLE employee (
    emp_id   NUMBER(5),
    emp_name VARCHAR(10),
    salary   NUMBER(10),
    dept_no  NUMBER(5)
);

insert into employee values(101,'Smit',10000,20);
insert into employee values(102,'Vani',20000,20);
insert into employee values(103,'Puja',25000,20);
insert into employee values(104,'Kumar',21000,10);
insert into employee values(105,'Alin',21000,10);
insert into employee values(106,'John',25000,20);
select * from employee;

CREATE TABLE emp_raise (
    emp_no NUMBER(5),
    dt     DATE,
    salary NUMBER(10)
);
select * from emp_raise;

DECLARE
    CURSOR c_emp IS
    SELECT
        emp_id,
        salary,
        dept_no
    FROM
        employee
    WHERE
        dept_no = 20;
BEGIN
    FOR emp_rec IN c_emp LOOP
        UPDATE employee
        SET
            salary = emp_rec.salary + 1000
        WHERE
            emp_id = emp_rec.emp_id;
        SELECT
            salary
        INTO emp_rec.salary
        FROM
            employee
        WHERE
            emp_id = emp_rec.emp_id;
        INSERT INTO emp_raise VALUES (emp_rec.emp_id,sysdate,emp_rec.salary);
        dbms_output.put_line(emp_rec.emp_id|| ' '|| emp_rec.salary);
    END LOOP;
    COMMIT;
END;

