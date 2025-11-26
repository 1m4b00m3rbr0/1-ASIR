--6.    Construir un bloque que dados dos números enteros me permita obtener su producto
--      utilizando únicamente la operación de sumar.

SET SERVEROUTPUT ON;

DECLARE 

    A NUMBER:= &A;
    B NUMBER:= &B;
    PRODUCTO NUMBER := 0;
    I  PLS_INTEGER := 1;
    
BEGIN

    WHILE I <= A LOOP
    
        PRODUCTO := PRODUCTO + B;
        I := I + 1;
        
    END LOOP;

    DBMS_OUTPUT.PUT_LINE( 'EL PRODUCTO ES ' || PRODUCTO );
    
END;