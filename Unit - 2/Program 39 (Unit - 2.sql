/* Program 39: Write a PL/SQL block that will display the name and salary of the first 6
employees getting the highest salary. */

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

DECLARE
    CURSOR c_emp IS
    SELECT
        emp_name,
        salary
    FROM
        employee
    ORDER BY
        salary DESC;
    c_ename  employee.emp_name%TYPE;
    c_salary employee.salary%TYPE;
BEGIN
    OPEN c_emp;
    dbms_output.put_line('NAME  SALARY');
    LOOP
        FETCH c_emp INTO
            c_ename,
            c_salary;
        EXIT WHEN c_emp%rowcount = 3
        OR c_emp%notfound;
        dbms_output.put_line(c_ename|| '  '|| c_salary);
    END LOOP;
    CLOSE c_emp;
END;