/* Program 60: The salesman master table records the salesman_no, salesman_name, ytd_sales,
rate_of_commission along with the minimum tgt_to_get.

A salesman is eligible for commission only when a salesman achieves the target sales.

When commission in paid the commission amount along with the salesman_no and the date_of_payment is
recorded in commission _payable table. */

CREATE TABLE salesman_master (
    salesmanno       VARCHAR2(6),
    salesman_name    VARCHAR2(50),
    rateofcommission NUMBER,
    tgt_to_get       NUMBER,
    ytd_sales        NUMBER
);

INSERT INTO Salesman_master VALUES ('S00001', 'Kiran', 5, 100, 50);
INSERT INTO Salesman_master VALUES ('S00002', 'Manish', 4, 200, 300);
INSERT INTO Salesman_master VALUES ('S00003', 'Ravi', 3, 200, 350);
INSERT INTO Salesman_master VALUES ('S00004', 'Ashish', 7, 200, 150);
select * from salesman_master;

CREATE TABLE commission_payable (
    Salesman_no         VARCHAR2(6),
    Date_ofpayment      DATE,
    Commision_amount    NUMBER
);
select * from commission_payable;

DECLARE
    less_than_target EXCEPTION;
    sman_no_var      salesman_master.Salesmanno%TYPE;
    tgt_sales        salesman_master.Tgt_To_Get%TYPE;
    act_sales        salesman_master.Ytd_Sales%TYPE;
    comm_rate        salesman_master.RateofCommission%TYPE;
    v_commission     NUMBER;
BEGIN
    SELECT
        Salesmanno,
        RateofCommission,
        Tgt_To_Get,
        Ytd_Sales
    INTO
        sman_no_var,
        comm_rate,
        tgt_sales,
        act_sales
    FROM
        salesman_master
    WHERE
        Salesmanno = '&sman_no';

    IF act_sales < tgt_sales THEN
        RAISE less_than_target;
    ELSE
        v_commission := act_sales * comm_rate / 100;
        INSERT INTO commission_payable (Salesman_no, Date_ofpayment, Commision_amount)
        VALUES (sman_no_var, SYSDATE, v_commission);
        DBMS_OUTPUT.PUT_LINE('Commission of ' || v_commission || ' inserted for Salesman ' || sman_no_var);
        COMMIT;
    END IF;

EXCEPTION
    WHEN less_than_target THEN
        DBMS_OUTPUT.PUT_LINE('Salesman ' || sman_no_var || ' is not entitled to get commission.');
        ROLLBACK;
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Salesman number &sman_no not found.');
END;