/* Program 29: PL/SQL Block to insert sample data into test_table. */

CREATE TABLE test_table (
    id    NUMBER(5) PRIMARY KEY, 
    name  VARCHAR2(50) NOT NULL  
);
select * from test_table;

DECLARE
    counter NUMBER := 1;
BEGIN
    LOOP
        INSERT INTO test_table (id,name) VALUES ( counter,'TestName ' || counter );
        dbms_output.put_line('data is inserted '|| ' '|| counter);
        counter := counter + 1;
        EXIT WHEN counter > 5;
    END LOOP;
END;

