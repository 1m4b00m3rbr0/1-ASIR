-- 14.  Construir un bloque que dados dos números enteros: un dividendo y un divisor, me
--      permita obtener la división entera y el resto de la división entera utilizando únicamente
--      las operaciones de sumar y restar. 

SET SERVEROUTPUT ON;

DECLARE

    DIVIDENDO NUMBER := &NUM1;
    DIVISOR NUMBER := &NUM2;
    COCIENTE NUMBER := 0;

BEGIN

    WHILE DIVIDENDO >= DIVISOR LOOP
    
        DIVIDENDO := DIVIDENDO - DIVISOR;
        COCIENTE := COCIENTE + 1;
    
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE(COCIENTE);

END;