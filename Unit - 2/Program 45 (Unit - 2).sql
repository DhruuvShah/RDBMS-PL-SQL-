/* Program 45: Write a PL/SQL code block to display employee’s name using parameterized
cursor in for loop. */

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
    CURSOR c (
        no NUMBER
    ) IS
    SELECT
        emp_name
    FROM
        employee
    WHERE
        dept_no = no;
    tmp employee%rowtype;
BEGIN
    FOR tmp IN c(&dept_no) LOOP
        dbms_output.put_line('Employee name'|| ' '|| tmp.emp_name);
    END LOOP;
END;