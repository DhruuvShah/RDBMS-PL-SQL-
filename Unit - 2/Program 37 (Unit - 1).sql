/* Program 37: Write a PL/SQL code block to update the table and increase salary of each
customer by 5000. Display appropriate message based on the existence of the record using
%rowcount in the employee table. */

CREATE TABLE customer (
    c_id      NUMBER(1),
    c_name    VARCHAR(10),
    c_age     NUMBER(2),
    c_address VARCHAR(20),
    c_salary  NUMBER(10)
);

insert into customer values(1,'Ramesh',23,'Allahbad',20000);
insert into customer values(2,'Suresh',22,'Kanpur',22000);
insert into customer values(3,'Mahesh',24,'Ghaziabad',24000);
insert into customer values(4,'Chandan',25,'Noida',26000);
insert into customer values(5,'Alex',21,'Paris',28000);
insert into customer values(6,'Sunita',20,'Delhi',30000);
select * from customer;

DECLARE
    total_rows NUMBER(2);
BEGIN
    UPDATE customer
    SET
        c_salary = c_salary + 5000;
    IF SQL%notfound THEN
        dbms_output.put_line('No customer updated');
    ELSIF SQL%found THEN
        total_rows := SQL%rowcount;
        dbms_output.put_line('Customers Updated '|| total_rows);
    END IF;
END;