-- 7. Codificar un procedimiento que reciba como parámetros un número de departamento, un importe y un porcentaje; y suba el salario a todos los empleados del departamento indicado en la llamada. La subida será el porcentaje o el importe indicado en la llamada (el que sea más beneficioso para el empleado en cada caso).

CREATE OR REPLACE PROCEDURE SUBIR_SUELDO(
    NUM_DEP EMPLOYEES.DEPARTMENT_ID%TYPE, 
    IMP EMPLOYEES.SALARY%TYPE, 
    PORCENT NUMBER)
AS
    CURSOR C1 IS
        SELECT EMPLOYEE_ID, SALARY
        FROM EMPLOYEES
        WHERE DEPARTMENT_ID = NUM_DEP;
    REG C1%ROWTYPE;
    SUBIDA NUMBER;
BEGIN
    OPEN C1;
    FETCH C1 INTO REG;
    WHILE C1%FOUND LOOP
        -- Calcula el aumento como el mayor entre un monto fijo y un porcentaje del salario actual
        SUBIDA := GREATEST(IMP, REG.SALARY * (PORCENT / 100));
        
        -- Imprime el ID del empleado, el salario actual y el nuevo salario
        DBMS_OUTPUT.PUT_LINE(REG.EMPLOYEE_ID || ': ' || REG.SALARY || ' >> ' || (REG.SALARY + SUBIDA));
        
        -- Actualiza el salario en la base de datos
        UPDATE EMPLOYEES 
        SET SALARY = REG.SALARY + SUBIDA 
        WHERE EMPLOYEE_ID = REG.EMPLOYEE_ID;

        -- Sigue con el próximo registro
        FETCH C1 INTO REG;
    END LOOP;
    CLOSE C1;
END;

SET SERVEROUTPUT ON;

EXEC SUBIR_SUELDO(20, 170, 1);