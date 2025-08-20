CREATE TABLE product_master (
    product_no VARCHAR(7),
    sell_price NUMBER(5)
);

insert into product_master values('P00001',3000);
insert into product_master values('P00002',4000);
insert into product_master values('P00003',5000);
select * from product_master;

CREATE TABLE old_price_table (
    product_no  VARCHAR(7),
    date_change DATE,
    old_price   NUMBER(5)
);
select * from old_price_table;

DECLARE
    selling_price NUMBER(10, 2);
BEGIN
    SELECT
        sell_price
    INTO selling_price
    FROM
        product_master
    WHERE
        product_no = 'P00001';

    IF selling_price < 4000 THEN
        GOTO add_old_price;
    ELSE
        dbms_output.put_line('Current price of P00001 is' || selling_price);
    END IF;

    << add_old_price >> UPDATE product_master
    SET
        sell_price = 4000
    WHERE
        product_no = 'P00001';
    INSERT INTO old_price_table VALUES ( 'P00001',
                                         sysdate,
                                         selling_price );

    dbms_output.put_line('Current price of P00001 is 4000');
END;