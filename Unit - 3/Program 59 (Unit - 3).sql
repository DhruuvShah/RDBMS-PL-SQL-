/* Program 59: Write a PL/SQL code block that checks whether a user has sufficient balance and raises an
exception for business validation if the balance is insufficient. */

DECLARE
    insufficient_funds EXCEPTION;
    acc_bal NUMBER := 100;
BEGIN
    IF acc_bal < 200 THEN
        RAISE insufficient_funds;
    END IF;
    dbms_output.put_line('Transaction Successfull');
EXCEPTION
    WHEN insufficient_funds THEN
        dbms_output.put_line('Insufficient funds for transaction');
END;