-- 10.  Construir un bloque que dado un número entero introducido por teclado me calcule
--      la suma de todos los números impares positivos anteriores al mismo

SET SERVEROUTPUT ON;

DECLARE

    A NUMBER := &A;
    RESULTADO NUMBER:= 0;
    
BEGIN

    IF MOD(A,2) = 0 THEN
    
        A := A + 1;
        
    ELSIF MOD(A,2) = 1 THEN
    
        A := A - 2;
    
    END IF;
    
    WHILE A > 1 LOOP

        RESULTADO := RESULTADO + A;    
        A := A - 2;
        DBMS_OUTPUT.PUT_LINE( RESULTADO );

        
    END LOOP;
    
    IF A = 1 THEN
    
    RESULTADO := RESULTADO + A;
    
    END IF;
    
    DBMS_OUTPUT.PUT_LINE( RESULTADO );

END;
    
