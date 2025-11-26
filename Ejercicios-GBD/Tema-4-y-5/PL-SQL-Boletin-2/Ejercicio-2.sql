-- 2.   Escribir un procedimiento que reciba una cadena y visualice el nombre y el número de empleado de todos los empleados cuyo nombre contenga la cadena especificada. Al finalizar visualizar el número de empleados mostrados.

CREATE OR REPLACE PROCEDURE VER_EMP (CAD VARCHAR2)
    AS
    CURSOR VER_EMP_CURS IS 
        SELECT FIRST_NAME || LAST_NAME NOMBRE, EMPLOYEE_ID
        FROM EMPLOYEES
        WHERE (FIRST_NAME || LAST_NAME) LIKE '%' || CAD || '%';
    REG VER_EMP_CURS%ROWTYPE;
BEGIN
    OPEN VER_EMP_CURS;
        LOOP
            FETCH VER_EMP_CURS INTO REG;
            EXIT WHEN VER_EMP_CURS%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE(REG.NOMBRE || ' ' || REG.EMPLOYEE_ID);
        END LOOP;
    CLOSE VER_EMP_CURS;
END;

SET SERVEROUTPUT ON;


EXEC VER_EMP('M');