-- 9.   Construir un bloque que dadas dos cadenas introducidas por teclado me diga cuál de
--      las dos es la mayor o si son iguales.

SET SERVEROUTPUT ON;

DECLARE

    A VARCHAR2(100) := '&A';
    B VARCHAR2(100) := '&B';

BEGIN

    IF A > B THEN
    
        DBMS_OUTPUT.PUT_LINE( 'DE ENTRE ' || A || ' Y ' || B || ' EL MAYOR ES ' || A );    
    
    ELSIF B > A THEN
    
        DBMS_OUTPUT.PUT_LINE( 'DE ENTRE ' || A || ' Y ' || B || ' EL MAYOR ES ' || B );    
    
    ELSIF B = A THEN
    
        DBMS_OUTPUT.PUT_LINE( 'lOS DOS SON IGUALES' );

    END IF;


END;