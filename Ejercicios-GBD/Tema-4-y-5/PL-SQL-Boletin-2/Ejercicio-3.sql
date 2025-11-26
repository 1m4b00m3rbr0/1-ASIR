-- 3.  Escribe un programa que visualice el apellido y el salario de los cinco empleados que tienen el salario más alto.

CREATE OR REPLACE PROCEDURE VER_MAXIMOS
AS
    CURSOR MAX_CURS IS
        SELECT LAST_NAME, SALARY
        FROM EMPLOYEES
        ORDER BY SALARY DESC;
    REG MAX_CURS%ROWTYPE;
    CONT NUMBER := 0;
BEGIN
    OPEN MAX_CURS;
    LOOP
        FETCH MAX_CURS INTO REG;
        EXIT WHEN CONT = 5 OR MAX_CURS%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(REG.LAST_NAME || ' ' || REG.SALARY);
        CONT := CONT +1;
    END LOOP;
    CLOSE MAX_CURS;
END;

SET SERVEROUTPUT ON;

EXEC VER_MAXIMOS;