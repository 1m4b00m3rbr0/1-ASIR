-- 15.  Representar los numeros enteros que hay entre dos números enteros que se introducen por teclado. De los dos numeros tecleados, no se sabe cual es el mayor y cual es el menor.

SET SERVEROUTPUT ON;

DECLARE
    NUM1 NUMBER:= &NUM1;
    NUM2 NUMBER:= &NUM2;
    MAYOR NUMBER;
    MENOR NUMBER;
BEGIN
    IF NUM1 > NUM2 THEN
        MAYOR:= NUM1;
        MENOR:= NUM2;
    ELSE
        MAYOR:= NUM2;
        MENOR:= NUM1;
    END IF;
    FOR I IN MENOR..MAYOR LOOP
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;
END;