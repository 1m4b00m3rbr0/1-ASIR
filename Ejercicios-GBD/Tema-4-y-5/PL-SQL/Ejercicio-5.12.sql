-- 12.  Construir un bloque que pida un número por teclado e imprima los 5 números
--      siguientes si el número introducido es par y los 5 números anteriores si es impar. 

SET SERVEROUTPUT ON;

DECLARE

    A NUMBER := &A;
    
BEGIN
    IF MOD(A,2) = 0 THEN
        FOR I IN A+1..A+5 LOOP
            DBMS_OUTPUT.PUT_LINE (I);
        END LOOP;
    ELSE
        FOR I IN REVERSE A-5..A-1 LOOP
            DBMS_OUTPUT.PUT_LINE (I);
        END LOOP;
    END IF;
END;