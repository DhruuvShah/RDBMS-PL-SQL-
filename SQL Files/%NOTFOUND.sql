Declare
eid employee.emp_id%type;
Begin 
Update employee set sal=sal*0.15 where emp_id=&eid;
If SQL%NOTFOUND THEN
dbms_output.put_line ('Employee No. Does not exist');
Else 
dbms_output.put_line ('Employee record modified successfully');
END IF;
END;