-- 6.   Desarrollar un procedimiento que permita insertar nuevos departamentos según las siguientes especificaciones (sobre la tabla departments): Se pasará al procedimiento el nombre del departamento y la localidad. El procedimiento insertará la fila nueva asignando como número de departamento la decena siguiente al número mayor de la tabla. (Aunque lo correcto sería usar una secuencia)

CREATE OR REPLACE PROCEDURE NUEVO_DEP(NOMB DEPARTMENTS.DEPARTMENT_NAME%TYPE, LOCALI DEPARTMENTS.LOCATION_ID%TYPE) 
AS
    MAX_ID PLS_INTEGER;
BEGIN
    SELECT MAX(DEPARTMENT_ID)
    INTO MAX_ID FROM DEPARTMENTS;
    IF MAX_ID IS NULL THEN
        MAX_ID:=10;
    ELSE
        MAX_ID:=MAX_ID+10;
    END IF;
    INSERT INTO DEPARTMENTS (DEPARTMENT_ID,DEPARTMENT_NAME, LOCATION_ID)
    VALUES(MAX_ID, NOMB, LOCALI);
END;

SET SERVEROUTPUT ON;

EXEC NUEVO_DEP(NUEVO_DEPARTAMENTO, HUELVA);