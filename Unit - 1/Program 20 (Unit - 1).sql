/* Program 20: Write a PL/SQL code block that will accept an account number from user, check
if the users balance is less than the minimum balance 10000, only then deduct Rs. 100/- from
the balance. The process is fired on the ACCT_MSTR table. */

CREATE TABLE acct_mstr (
    acc_no   NUMBER(10) PRIMARY KEY,
    cur_bal  NUMBER(12, 2) NOT NULL,
    acc_type VARCHAR2(20)
);

INSERT INTO acct_mstr (acc_no, cur_bal, acc_type) VALUES (1001, 6500.00, 'SAVINGS'); 
INSERT INTO acct_mstr (acc_no, cur_bal, acc_type) VALUES (1002, 4500.00, 'CHECKING'); 
select * from acct_mstr;


DECLARE
    v_bal    acct_mstr.cur_bal%TYPE;
    v_acc_no acct_mstr.acc_no%TYPE;
    min_bal  NUMBER := 5000;
    debit    NUMBER := 100;
BEGIN
    v_acc_no := &v_acc_no;
    SELECT
        cur_bal
    INTO v_bal
    FROM
        acct_mstr
    WHERE
        acc_no = v_acc_no;

    IF v_bal < min_bal THEN
        v_bal := v_bal - debit;
        UPDATE acct_mstr
        SET
            cur_bal = v_bal
        WHERE
            acc_no = v_acc_no;
        dbms_output.put_line('Your balance after deduction ' || v_bal);
    ELSE
        dbms_output.put_line('Your balance is sufficient ' || v_bal);
    END IF;
END;