-- 10.  Construir un bloque que dado un número entero introducido por teclado me calcule
--      la suma de todos los números impares positivos anteriores al mismo

SET SERVEROUTPUT ON;

DECLARE

    SUMA NUMBER := 0;
    NUM NUMBER := &NUM;
    
BEGIN

    FOR I IN 1..NUM-1 LOOP
    
        IF MOD(I,2)=1 THEN
        
            SUMA := SUMA + I;
            
        END IF;
        
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE( 'La suma da ' || SUMA );
    
END;
    