-- 16.  Construir un bloque que lea un número entero positivo y averigue si es perfecto. Un numero es perfecto cuando es igual a la suma de sus divisores excepto el mismo.

SET SERVEROUTPUT ON;

DECLARE
    NUM1 NUMBER:= &NUM1;
    SUMA NUMBER:= 0;
BEGIN
    FOR I IN 1..NUM1-1 LOOP
        IF MOD(NUM1, I) = 0 THEN
            SUMA:= SUMA + I;
        END IF;

    END LOOP;
    IF NUM1 = SUMA THEN
        DBMS_OUTPUT.PUT_LINE(NUM1 || ' es perfecto');
    ELSE
        DBMS_OUTPUT.PUT_LINE(NUM1 || ' no es perfecto');
    END IF;
END;