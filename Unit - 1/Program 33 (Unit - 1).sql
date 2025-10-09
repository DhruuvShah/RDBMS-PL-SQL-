/* Program 31: Write a PL/SQL block of code to achieve the following: If the price of product
‘P00001’ is less than 4000, then change the price to 4000. The price change is to be recorded
in the old_price table along with product_no and the date on which the price was last changed. */

CREATE TABLE product_master (
    product_no VARCHAR(20),
    sell_price NUMBER
);
select * from product_master;

CREATE TABLE old_price (
    product_no  VARCHAR(30),
    date_change DATE,
    old_price   NUMBER
);
select * from old_price;

INSERT INTO product_master VALUES ('P00001',32000);

DECLARE
    v_sellingprice product_master.sell_price%TYPE;
BEGIN
    SELECT
        sell_price
    INTO v_sellingprice
    FROM
        product_master
    WHERE
        product_no = 'P00001';

    IF v_sellingprice < 4000 THEN
        GOTO add_old_price;
    ELSE
        dbms_output.put_line('Current price of P00001 is ' || v_sellingprice);
    END IF;

    << add_old_price >> UPDATE product_master
    SET
        sell_price = 4000
    WHERE
        product_no = 'P00001';
    INSERT INTO old_price (
        product_no,
        date_change,
        old_price
    ) VALUES ( 'P00001',
               sysdate,
               v_sellingprice );
    dbms_output.put_line('Data is inserted and updated with new price of P00001 is 4000');
END;