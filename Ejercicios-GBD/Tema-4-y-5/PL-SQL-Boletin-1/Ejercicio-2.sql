-- 2.   Escribir un bloque que visualice el salario del empleado con id 122 en pesetas (se sabe que esta en euros, 1 euro equivale a 166.386 pesetas).

SET SERVEROUTPUT ON;

    DECLARE
        SALARIO EMPLOYEES.SALARY%TYPE;
    BEGIN
        SELECT SALARY INTO SALARIO FROM EMPLOYEES
        WHERE EMPLOYEE_ID = 122;
        DBMS_OUTPUT.PUT_LINE('El salario suyo es ' || salario * 166.386);
    END;