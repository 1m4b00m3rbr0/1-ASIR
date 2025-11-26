--  11. Construir un bloque que imprima, cuente y sume los números que son múltiplos de
--      2 o de 3 que hay entre 1 y 50.

SET SERVEROUTPUT ON;

DECLARE

    RESULTADO NUMBER := 0;
    I NUMBER := 1;
    TOTALNUM NUMBER := 0;

BEGIN
    WHILE I <= 50 LOOP
        IF MOD(I,2) = 0 OR MOD(I,3) = 0 THEN
            RESULTADO := RESULTADO + I;
            TOTALNUM := TOTALNUM + 1;
            DBMS_OUTPUT.PUT( I || ', ' );
        END IF;
        I := I + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE( ' ' );
    DBMS_OUTPUT.PUT_LINE( ' ' );
    DBMS_OUTPUT.PUT_LINE( 'Ha contado ' || TOTALNUM || ' numeros' );
    DBMS_OUTPUT.PUT_LINE( ' ' );
    DBMS_OUTPUT.PUT_LINE( RESULTADO );
END;