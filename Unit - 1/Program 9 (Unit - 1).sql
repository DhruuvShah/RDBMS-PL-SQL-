-- Program 9: Write a PL/SQL code to retrieve salary from the employees table whose employee id is 2.

CREATE TABLE employees (
    emp_id   NUMBER,
    emp_name VARCHAR(30),
    salary   NUMBER
);

INSERT INTO employees values(1, 'Kiran',10000); 
INSERT INTO employees values(2, 'Manoj', 20000);
select * from employees;

select salary from employees where emp_id = 2;
