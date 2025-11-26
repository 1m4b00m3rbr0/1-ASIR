-- 10.  Construir un bloque que dado un número entero introducido por teclado me calcule
--      la suma de todos los números impares positivos anteriores al mismo

SET SERVEROUTPUT ON;

DECLARE

    SUMA NUMBER := 0;
    NUM NUMBER := &NUM;
    I PLS_INTEGER := 1;
    
BEGIN

    WHILE I < NUM LOOP
    
        SUMA:= SUMA + I;
        I := I + 2;
        
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE( 'La suma da ' || SUMA );
    
END;
    