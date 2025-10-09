-- Program 19: Write a PL/SQL code block that checks if the ordered quantity meets a minimum requirement of 3 units and display message to order more if necessary.

DECLARE
    ordered_quantity       NUMBER := 5;
    minimum_order_quantity NUMBER := 3;
BEGIN
    IF ordered_quantity >= minimum_order_quantity THEN
        dbms_output.put_line('Order is sufficient.');
    ELSE
        dbms_output.put_line('Please order atleast ' || minimum_order_quantity);
    END IF;
END;