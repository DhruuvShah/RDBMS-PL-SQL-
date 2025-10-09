create table employee(
emp_id number(6),
emp_name varchar(10),
sal number(6)
);

insert into employee values(101,'John',1000);
insert into employee values(102,'Bob',2000);
insert into employee values(103,'Ivan',3000);
select * from employee;

DECLARE
 total_rows number (2);
BEGIN
UPDATE employee SET sal = sal + 5000;
IF sql%notfound THEN
 dbms_output.put_line ('No employees updated');
 ELSIF sql%found THEN 
total_rows := sql%rowcount;
 dbms_output.put_line (total_rows ||' Employees updated');
END IF;
END;
