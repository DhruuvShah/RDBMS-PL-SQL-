CREATE TABLE employee (
    emp_id   NUMBER(6),
    emp_name VARCHAR(10),
    sal      NUMBER(6)
);
select * from employee;
INSERT INTO employee VALUES (101,'John',1000 );

Declare
eid employee.emp_id%type;
Begin 
Update employee set sal=sal*0.15 where emp_id =&eid;
If SQL%FOUND THEN
dbms_output.put_line ('Employee record modified successfully');
Else 
dbms_output. put_line ('Employee no.does not exist');
END IF;
END;
