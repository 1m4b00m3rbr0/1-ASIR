--  Crea un procedimiento llamado listado que visualice los distintos oficios que ocupan los empleados del departamento pasado como parámetro.

CREATE OR REPLACE PROCEDURE LISTADO (DEP EMPLOYEES.DEPARTMENT_ID%TYPE)
AS
    CURSOR CURS2 IS SELECT DISTINCT JOB_ID
        FROM EMPLOYEES WHERE DEPARTMENT_ID=DEP;
    V_OFICIO EMPLOYEES.JOB_ID%TYPE;
BEGIN
    OPEN CURS2;
        LOOP
            FETCH CURS2 INTO V_OFICIO;
            EXIT WHEN CURS2%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE (V_OFICIO);
        END LOOP;
    CLOSE CURS2;
END;