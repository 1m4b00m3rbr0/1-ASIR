-- 8.   Escribir un procedimiento que suba el sueldo de todos los empleados que ganen menos que el salario medio de su oficio. La subida será del 50% de la diferencia entre el salario del empleado y la media de su oficio.

CREATE OR REPLACE PROCEDURE SUBIR_SUELDO
AS
    CURSOR C1 IS
        SELECT E.EMPLOYEE_ID, E.SALARY, E.JOB_ID, J.AVG_SALARY
        FROM EMPLOYEES E
        JOIN (SELECT JOB_ID, AVG(SALARY) AS AVG_SALARY FROM EMPLOYEES GROUP BY JOB_ID) J
        ON E.JOB_ID = J.JOB_ID
        WHERE E.SALARY < J.AVG_SALARY;  -- Filtra directamente los empleados que ganan menos que la media
        SUBIDA NUMBER;
BEGIN
    FOR REG IN C1 LOOP
        -- Calcula el aumento como 50% de la diferencia entre el salario medio y el salario actual
        SUBIDA := (REG.AVG_SALARY - REG.SALARY) * 0.5;

        -- Actualiza el salario en la base de datos
        UPDATE EMPLOYEES SET SALARY = REG.SALARY + SUBIDA WHERE EMPLOYEE_ID = REG.EMPLOYEE_ID;

        -- Podría incluirse un output para seguimiento o depuración
        DBMS_OUTPUT.PUT_LINE('Empleado ID ' || REG.EMPLOYEE_ID || ' Salario actualizado a: ' || (REG.SALARY + SUBIDA));
    END LOOP;
END;

SET SERVEROUTPUT ON;

EXEC SUBIR_SUELDO;