-- 17.  Construir un bloque que pida un número entero positivo por teclado e imprima todos
--      sus múltiplos que sean menores o iguales a 100.

SET SERVEROUTPUT ON;

DECLARE

    NUMERO NUMBER := &NUMERO;
    CONT NUMBER := 0;

BEGIN

    WHILE NUMERO*CONT < 100 LOOP
    
        DBMS_OUTPUT.PUT_LINE(NUMERO*CONT);
        CONT := CONT + 1;
    
    END LOOP;

END;