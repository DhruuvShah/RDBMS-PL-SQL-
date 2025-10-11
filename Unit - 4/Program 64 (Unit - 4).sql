/* Program 64: Create a trigger named statement_LOG_trigger on the employees table that logs every
INSERT, UPDATE, or DELETE operation into the log_table. This trigger fired when insert, update and
delete is fired on the student table. */

CREATE TABLE student (
    s_id   NUMBER PRIMARY KEY,
    s_name VARCHAR2(50),
    mob    NUMBER
);
select * from student;

CREATE TABLE log_table (
    operation VARCHAR2(10),
    username  VARCHAR2(30),
    log_date  DATE
);
select * from log_table;

CREATE OR REPLACE TRIGGER statement_log AFTER
    INSERT OR UPDATE OR DELETE ON student
BEGIN
    IF inserting THEN
        INSERT INTO log_table (operation,username,log_date) VALUES ('INSERT',user,sysdate);
    ELSIF updating THEN
        INSERT INTO log_table (operation,username,log_date) VALUES ('UPDATE',user,sysdate);
    ELSIF deleting THEN
        INSERT INTO log_table (operation,username,log_date) VALUES ('DELETE',user,sysdate);
    END IF;
END;

INSERT INTO student (s_id,s_name,mob) VALUES (1,'John Doe',987654321);
UPDATE student SET mob = 879654321 WHERE s_id = 1;
DELETE FROM student WHERE s_id = 1;
SELECT * FROMlog_table;