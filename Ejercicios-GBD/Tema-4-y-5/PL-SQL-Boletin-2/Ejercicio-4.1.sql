-- 4.   Codifica un programa que visualice los dos empleados que ganan menos de cada oficio


DECLARE 
    CURSOR C IS --Declara un cursor que selecciona todos los trabajadores en grupos por titulo de trabajo y ordenados por salario
        SELECT JOB_ID, SALARY, EMPLOYEE_ID, FIRST_NAME, LAST_NAME
        FROM EMPLOYEES
        ORDER BY JOB_ID, SALARY;
    REG C%ROWTYPE;
    CONT PLS_INTEGER;
    JOBAUX EMPLOYEES.JOB_ID%TYPE;
BEGIN
    OPEN C; --Abre el cursor y ejecuta un while mientras tenga lineas
    FETCH C INTO REG;
    WHILE C%FOUND LOOP
        JOBAUX:= REG.JOB_ID; --Hace que se la auxiliar y el contador se reinicen al nuevo job_id
        CONT :=0;
        DBMS_OUTPUT.PUT_LINE(REG.JOB_ID);
        WHILE JOBAUX = REG.JOB_ID AND C%FOUND LOOP --Mientras que haya lineas a trabajar y el numero de lineas pasadas no sea mas de 2, se enseña a los trabajadores de ese titulo
            IF CONT < 2 THEN
                DBMS_OUTPUT.PUT_LINE('      ' ||REG.EMPLOYEE_ID || ' ' || REG.SALARY || ' ' || REG.FIRST_NAME || ' ' || REG.LAST_NAME);
                CONT := CONT + 1;
            END IF;
            FETCH C INTO REG; -- esto se pone porque necesita pasar a la siguiente linea, si no se han pasado mas de 2 veces, se enseñara el contenido del IF de arriba, de otro modo, se pasara a la siguiente linea
        END LOOP;
    END LOOP;
END;