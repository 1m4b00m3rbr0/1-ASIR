-- 18.  Construir un bloque que imprima, cuente y sume los múltiplos de 10 hasta un cierto
--      número entero positivo que se introduce por teclado.

SET SERVEROUTPUT ON;

DECLARE

    NUMERO NUMBER := &NUMERO;
    CONT NUMBER := 0;
    RESULTADO NUMBER := 0;

BEGIN

    WHILE 10*CONT <= NUMERO LOOP
    
        DBMS_OUTPUT.PUT_LINE(10*CONT);
        RESULTADO := RESULTADO + (10* CONT);
        CONT := CONT + 1;
    
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE( ' ' );
    DBMS_OUTPUT.PUT_LINE( RESULTADO );

END;