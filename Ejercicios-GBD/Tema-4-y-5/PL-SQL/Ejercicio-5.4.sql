--4.    Construir un bloque que me diga si un año determinado es o no bisiesto.
--      Recordatorio: Un año es bisiesto si es divisible por 4 y no es divisible por 100 o es
--      divisible por 400.

SET SERVEROUTPUT ON;

DECLARE

    ano NUMBER(5) := &ANO;
 
BEGIN

    IF MOD(ano,4)=0 AND MOD(ano,100)!=0 
    OR MOD(ano,400)=0 THEN
    
        dbms_output.put_line('El año ' || ano || ' es bisiesto');
        
    ELSE
    
        dbms_output.put_line('El año ' || ano || ' no es bisiesto');
        
    END IF;
    
END;
