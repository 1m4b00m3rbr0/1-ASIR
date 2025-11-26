-- 19.   Construir un bloque que dado un número entero N calcule el factorial.

SET SERVEROUTPUT ON;

DECLARE

    NUMERO NUMBER := &NUMERO;
    RESULTADO NUMBER := 1;

BEGIN

    FOR I IN 1..NUMERO LOOP
    
        RESULTADO := RESULTADO * I;
    
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE(RESULTADO);

END;