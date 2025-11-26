--8.    Construir un bloque que me permita calcular de forma independiente la suma de los
--      números pares e impares comprendidos entre 1 y 200. Visualizar por pantalla ambas
--      sumas.

SET SERVEROUTPUT ON;

DECLARE

    A NUMBER := 0;
    B NUMBER := 0;

BEGIN

    FOR I IN 1..200 LOOP
    
        IF MOD(I, 2) = 0 THEN
    
            A := A + I;
    
        ELSE
    
            B := B + I;
        
        END IF;
    
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Suma pares: ' || A );
    DBMS_OUTPUT.PUT_LINE('Suma Impares: ' || B );

END;