/* Program 25: Write a PL/SQL code block to calculate the area of a circle for a value of radius
varying from 3 to 7. Store the radius and the corresponding values of calculated are in an
empty table named Areas, consisting of two columns Radius and Area. */

CREATE TABLE areas (
    radius NUMBER(5),
    area   NUMBER(14, 2)
);

DECLARE
    pi     CONSTANT NUMBER(4, 2) := 3.14;
    radius NUMBER(5);
    area   NUMBER(14, 2);
BEGIN
    radius := 3;
    WHILE radius <= 7 LOOP
        area := pi * power(radius, 2);
        INSERT INTO areas VALUES (radius,area);
        radius := radius + 1;
    END LOOP;
END;

select * from areas;

