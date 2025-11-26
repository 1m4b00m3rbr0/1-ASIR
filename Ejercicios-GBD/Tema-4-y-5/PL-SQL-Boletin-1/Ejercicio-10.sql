-- 10.  Escribir una funcion que, haciendo uso de la funcion anterior devuelva los trienios
--      que hay entre dos fechas. (Un trienio son tres anios completos).

    SET SERVEROUTPUT ON;

            CREATE OR REPLACE FUNCTION TRIENIO_DIF(FECHA1 DATE, FECHA2 DATE)
            RETURN NUMBER
            AS
                DIF_TRI NUMBER;
            BEGIN
                DIF_TRI:= FECHA1-FECHA2;
                RETURN FLOOR(DIF_TRI/(365*3));
            END TRIENIO_DIF;
            
            DECLARE
                f1 DATE := DATE '2010-01-01';
                f2 DATE := DATE '2001-01-02';
            BEGIN
                DBMS_OUTPUT.PUT_LINE(TRIENIO_DIF(f1, f2));
            END;