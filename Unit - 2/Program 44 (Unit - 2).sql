/* Program 44: Write a PL/SQL code block to display employee’s name and salary whose salary
is less than 55000 using parameterized cursor. */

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
    my_record employee%rowtype;
    CURSOR c1 (
        max_salary NUMBER
    ) IS
    SELECT
        *
    FROM
        employee
    WHERE
        salary < max_salary;
BEGIN
    OPEN c1(&enter_max_salary);
    LOOP
        FETCH c1 INTO my_record;
        EXIT WHEN c1%notfound;
        dbms_output.put_line('Name = '|| my_record.emp_id|| ', salary = ' || my_record.salary);
    END LOOP;
    CLOSE c1;
END;
