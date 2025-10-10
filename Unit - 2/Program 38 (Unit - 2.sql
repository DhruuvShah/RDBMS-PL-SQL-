/* Program 38: Write a PL/SQL code block using explicit cursor and display employee’s name
and salary. */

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
    dt     NUMBER(5),
    salary NUMBER(10)
);
select * from emp_raise;

DECLARE
    CURSOR c_emp IS SELECT emp_name, salary FROM employee;
    c_ename  employee.emp_name%TYPE;
    c_salary employee.salary%TYPE;
BEGIN
    OPEN c_emp;
    FETCH c_emp INTO
        c_ename,
        c_salary;
    dbms_output.put_line('Employees name is'|| ' '|| c_ename|| ' '|| 'and salary is'|| ' '|| c_salary);
    CLOSE c_emp;
END;

