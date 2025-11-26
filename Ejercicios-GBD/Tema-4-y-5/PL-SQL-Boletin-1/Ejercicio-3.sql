--  3.  Escribe un bloque que muestre en pantalla el mensaje ‘Gana poco’ si el empleado de nombre Adam tiene un salario inferior a 4000 euros, si el salario es mayor o igual que 4000 y menor que 5000 el mensaje será ‘Gana algo más’ y si es superior o igual a 5000 ‘Gana lo suficiente’. (hacer uso del if).

SET SERVEROUTPUT ON;

    DECLARE 
        SALARIO EMPLOYEES.SALARY%TYPE;
    BEGIN
        SELECT SALARY INTO SALARIO FROM EMPLOYEES
        WHERE FIRST_NAME='Adam';
        IF SALARIO > 4000 THEN
            DBMS_OUTPUT.PUT_LINE('Gana poco');
        ELSIF SALARIO <= 4000 AND SALARIO >=5000 THEN
            DBMS_OUTPUT.PUT_LINE('Gana un poco mas');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Suficiente');
        END IF;
    END;