/* Program 42: Write a PL/SQL code block to display product name and product price using
cursor for loop. */

CREATE TABLE products (
    product_id    NUMBER(5),
    product_name  VARCHAR2(100),
    product_price NUMBER(10, 2)
);

INSERT INTO products VALUES (1,'Laptop',75000);
INSERT INTO products VALUES (2,'Smartphone',45000);
INSERT INTO products VALUES (3,'Headphones',2500);
INSERT INTO products VALUES (4,'Keyboard',1200);
INSERT INTO products VALUES (5,'Monitor',15000);
select * from products;

DECLARE
    CURSOR c_products IS
    SELECT
        product_name,
        product_price
    FROM
        products
    ORDER BY
        product_price DESC;
BEGIN
    FOR prod_rec IN c_products LOOP
        dbms_output.put_line(prod_rec.product_name|| ': $'|| prod_rec.product_price);
    END LOOP;
END;