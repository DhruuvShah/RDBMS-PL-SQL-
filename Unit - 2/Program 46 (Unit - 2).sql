/* Program 46: Write a PL/SQL code block to display all details of products based on chosen by
categories using parameterized cursor in a loop. */

CREATE TABLE product (
    product_id     NUMBER PRIMARY KEY, 
    product_name   VARCHAR2(100) NOT NULL,
    product_price          NUMBER(10, 2) NOT NULL, 
    category       VARCHAR2(50) NOT NULL, 
    quantity NUMBER NOT NULL, 
    description    VARCHAR2(255) 
);

INSERT INTO product VALUES (1, 'Smart Watch', 6990.99, 'Electronics', 150, 'Latest model');
INSERT INTO product VALUES (2, 'Earbuds', 1490.99, 'Electronics', 200, 'Noise-cancelling earbuds with long battery life.');
INSERT INTO product VALUES (3, 'HD TV', 89999.99, 'Electronics', 100, '55-inch 4K Ultra HD TV with smart features.');
INSERT INTO product VALUES (4, 'Speaker', 8900.99, 'Electronics', 300, 'Portable speaker with excellent sound quality.');
INSERT INTO product VALUES (5, 'Laptop', 49999.99, 'Electronics', 75, 'High-performance laptop for gaming and multitasking.');
INSERT INTO product VALUES (6, 'Office Chair', 15000.99, 'Furniture', 50, 'Ergonomic chair with adjustable settings.');
INSERT INTO product VALUES (7, 'Dining Table', 499.99, 'Furniture', 20, 'Elegant dining table made of solid wood.');
INSERT INTO product VALUES (8, 'Sofa Set', 8990.99, 'Furniture', 30, 'Comfortable sofa set with modern design.');
INSERT INTO product VALUES (9, 'Bed', 6490.99, 'Furniture', 40, 'Spacious king size bed with memory foam mattress.');
INSERT INTO product VALUES (10, 'Lamp LED', 290.99, 'Furniture', 150, 'Adjustable LED desk lamp with multiple brightness levels.');
INSERT INTO product VALUES (11, 'Running Shoes', 890.99, 'Clothing', 180, 'Comfortable running shoes with good grip.');
INSERT INTO product VALUES (12, 'Leather Jacket', 1990.99, 'Clothing', 60, 'Stylish leather jacket for cold weather.');
INSERT INTO product VALUES (13, 'Wool Sweater', 590.99, 'Clothing', 100, 'Warm wool sweater available in various sizes.');
INSERT INTO product VALUES (14, 'Denim Jeans', 490.99, 'Clothing', 120, 'Classic denim jeans with a comfortable fit.');
INSERT INTO product VALUES (15, 'Summer Dress', 390.99, 'Clothing', 140, 'Lightweight summer dress perfect for warm weather.');
INSERT INTO product VALUES (16, 'Blender Pro', 5000.99, 'Appliances', 70, 'High-power blender for smoothies and soups.');
select * from product;

DECLARE
    product_rec product%rowtype;
    CURSOR c_product (
        category_name VARCHAR
    ) IS
    SELECT
        *
    FROM
        product
    WHERE
        category = category_name;
BEGIN
    OPEN c_product('&Category_name');
LOOP FETCH C_PRODUCT INTO PRODUCT_REC ;
exit when c_product%notfound;
dbms_output.put_line('ID: ' || product_rec.product_id||' Name: ' || product_rec.product_name||' Price: ' || product_rec.product_price||' Category: ' || product_rec.category);
end loop;
close c_product;
end;

