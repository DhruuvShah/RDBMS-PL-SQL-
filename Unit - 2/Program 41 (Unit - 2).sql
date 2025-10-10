/* Program 41: The HRD manager has decided to raise the salary for all the employees in
department number 20 by RS. 1000. Whenever any such rise is given to the employees, a
record for the same is maintained in the emp_raise table. It includes the employee number,
the date when the raise was given and salary. Write a PL/SQL block to update the salary of
each employee and insert a record in the emp_raise table. */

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
        salary
    FROM
        employee
    WHERE
        dept_no = 20;
    c_empid  employee.emp_id%TYPE;
    c_salary employee.salary%TYPE;
BEGIN
    OPEN c_emp;
    LOOP
        FETCH c_emp INTO
            c_empid,
            c_salary;
        EXIT WHEN c_emp%notfound;
        c_salary := c_salary + 1000;
        IF c_emp%found THEN
            UPDATE employee
            SET
                salary = c_salary
            WHERE
                dept_no = 20;
            INSERT INTO emp_raise VALUES (c_empid,sysdate,c_salary);
            dbms_output.put_line(c_empid ||' '|| c_salary);
        END IF;
    END LOOP;
    COMMIT;
    CLOSE c_emp;
END;

