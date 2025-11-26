-- 7.   Construir un bloque que determine el precio de un billete de avión de ida y vuelta. El
--      usuario introducirá la distancia y el número de días de estancia. Si los kms. superan los
--      1000 y el número de días es superior a 7 se ofrece un descuento del 30%. El precio del
--      km es de 4,5€. Mostrar por pantalla el resultado.

SET SERVEROUTPUT ON;

DECLARE

    DISTANCIA NUMBER := &DISTANCIA;
    NODIAS NUMBER := &NODIAS;
    RESULTADO NUMBER;

BEGIN

    RESULTADO := DISTANCIA * NODIAS * 4.5 * 2 ;

    IF DISTANCIA > 1000 AND NODIAS > 7 THEN
    
    RESULTADO := RESULTADO - (RESULTADO * 30 / 100 );
    
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('El precio total asciende a ' || resultado || '€');


END;