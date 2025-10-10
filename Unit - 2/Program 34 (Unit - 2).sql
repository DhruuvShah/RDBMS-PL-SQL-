/* Program 34: Write a PL/SQL block of code that first withdraws an amount of Rs.1000. then
deposit an amount of 1,40,000. Update the current balance. Then check to see that the
current balance of all the accounts in the bank does not exceed Rs.2,00,000. If the balance
exceeds Rs.2, 00,000 then undo the deposit just made. */

CREATE TABLE acct_mstr (
    acct_no      VARCHAR2(10),
    status       VARCHAR2(1),
    opening_date DATE,
    acc_type     VARCHAR2(1),
    curbal       NUMBER
);

SELECT * FROM acct_mstr;

CREATE TABLE trans_mstr (
    trans_no VARCHAR(10),
    acct_no  VARCHAR(10),
    dt       DATE,
    acc_type VARCHAR2(1),
    dr_cr    VARCHAR2(1),
    amt      NUMBER,
    balance  NUMBER
);

SELECT * FROM trans_mstr;

DECLARE
    v_curbal acct_mstr.curbal%TYPE;
BEGIN
    INSERT INTO trans_mstr (
        trans_no,
        acct_no,
        dt,
        acc_type,
        dr_cr,
        amt,
        balance
    ) VALUES ('T100',
               '123456',
               DATE '2004-07-04',
               'C',
               'W',
               1000,
               70000);

    UPDATE acct_mstr
    SET
        curbal = curbal - 1000
    WHERE
        acct_no = '123456';

    SAVEPOINT no_update;

    INSERT INTO trans_mstr (
        trans_no,
        acct_no,
        dt,
        acc_type,
        dr_cr,
        amt,
        balance
    ) VALUES ('T101',
               '123456',
               DATE '2004-07-04',
               'C',
               'D',
               140000,
               171000);

    UPDATE acct_mstr
    SET
        curbal = curbal + 140000
    WHERE
        acct_no = '123456';

    SELECT
        SUM(curbal)
    INTO v_curbal
    FROM
        acct_mstr;

    IF v_curbal > 200000 THEN
        ROLLBACK TO SAVEPOINT no_update;
    END IF;
    COMMIT;
END;