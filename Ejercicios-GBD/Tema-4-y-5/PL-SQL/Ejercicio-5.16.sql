-- 16.  Construir un bloque que lea un numero entero positivo y averigue si es perfecto. Un numero es perfecto cuando es igual a la suma de sus divisores excepto el mismo.

SET SERVEROUTPUT ON;

DECLARE

    NUMERO NUMBER := &NUMERO;
    RESULTADO NUMBER := 0;

BEGIN

    FOR I IN 1..NUMERO/2 LOOP
    
        IF MOD(NUMERO,I) = 0 THEN
        
            RESULTADO := RESULTADO + I;
        
            DBMS_OUTPUT.PUT_LINE( I );

        
        END IF;
        
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE( '' );
    DBMS_OUTPUT.PUT_LINE( RESULTADO );
    
    IF RESULTADO = NUMERO THEN
    
        DBMS_OUTPUT.PUT_LINE( NUMERO || ' ES PERFECTO' );
    
    ELSE
            
        DBMS_OUTPUT.PUT_LINE( NUMERO || ' NO ES PERFECTO' );

    
    END IF;

END;