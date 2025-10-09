Declare 
 rows_affected char (4);
Begin
Update employee set sal=sal*0.15 where emp_id=101;
rows_affected: = to_Char(sql%rowcount);
If SQL%ROWCOUNT > 0 THEN
dbms_output.put_line (rows_affected ||’Employee records modified successfully’);
Else
dbms_output.put_line (‘there is no employee working’);
End if;
End;