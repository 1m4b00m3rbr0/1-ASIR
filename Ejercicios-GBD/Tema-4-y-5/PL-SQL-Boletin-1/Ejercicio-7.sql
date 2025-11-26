-- 7.   Reescribe el cOdigo de los dos ejercicios anteriores para convertirlos en funciones que retornen los valores que mostraban los procedimientos. Escriba un bloque que haga uso de las funciones anteriores.

--  Ejercicio 5

    CREATE OR REPLACE FUNCTION
        CAL_SUMA_FUNCT (NUM1 NUMBER, NUM2 NUMBER)
    RETURN NUMBER
    AS
    BEGIN
        RETURN NUM1+NUM2;
    END;

    SELECT CAL_SUMA_FUNCT(23,4375) FROM DUAL;

--  Ejercicio 6

    CREATE OR REPLACE FUNCTION
        INVIERTE_CADENA_FUNCT (CAD VARCHAR2)
    RETURN VARCHAR2
    AS
        INVERSA VARCHAR2(100):='';
    BEGIN
        FOR I IN REVERSE 1 .. LENGTH(CAD) LOOP
            INVERSA := INVERSA || SUBSTR (CAD, I, 1);
        END LOOP;
        RETURN(INVERSA);
    END;

    SELECT INVIERTE_CADENA_FUNCT ('HOLA') FROM DUAL;