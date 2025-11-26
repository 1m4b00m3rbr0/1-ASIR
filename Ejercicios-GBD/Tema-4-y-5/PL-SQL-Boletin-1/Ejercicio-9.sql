-- 9.   Desarrollar una funcion que devuelva el numero de anios completos que hay entre
--      dos fechas que se pasan como argumentos.

CREATE OR REPLACE FUNCTION anios_dif(FECHA1 DATE, FECHA2 DATE)
RETURN NUMBER
AS
    DIF NUMBER(6);
BEGIN
    DIF:= FECHA1-FECHA2;
    RETURN FLOOR(DIF/365);
END anios_dif;

SET SERVEROUTPUT ON;

DECLARE
    f1 DATE := DATE '2010-01-01';
    f2 DATE := DATE '2001-01-02';
BEGIN
    DBMS_OUTPUT.PUT_LINE(anios_dif(f1, f2));
END;