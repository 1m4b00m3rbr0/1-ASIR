-- 1.   Codificar un procedimiento que muestre el nombre de cada departamento y el número de empleados que tiene. Realizar diferentes versiones cambiando la estructura de control utilizada

CREATE OR REPLACE PROCEDURE VER_DEPT IS
    CURSOR dept_cursor IS
        SELECT D.DEPARTMENT_NAME, COUNT(E.EMPLOYEE_ID) AS EMP_COUNT
        FROM DEPARTMENTS D
        LEFT JOIN EMPLOYEES E ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
        GROUP BY D.DEPARTMENT_NAME;

    dept_rec dept_cursor%ROWTYPE;
BEGIN
    OPEN dept_cursor;
    LOOP
        FETCH dept_cursor INTO dept_rec;
        EXIT WHEN dept_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Departamento: ' || dept_rec.DEPARTMENT_NAME || ', Número de Empleados: ' || dept_rec.EMP_COUNT);
    END LOOP;
    CLOSE dept_cursor;
END;
/

SET SERVEROUTPUT ON;

EXEC VER_DEPT;