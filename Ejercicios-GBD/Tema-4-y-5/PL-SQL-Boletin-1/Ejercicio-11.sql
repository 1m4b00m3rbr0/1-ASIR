-- 11.  Escribir una funcion que devuelva solamente caracteres alfabeticos sustituyendo cualquier otro caracter por blancos a partir de una cadena que se pasara en la llamada.

    CREATE OR REPLACE FUNCTION SUST_CARACT(CAD VARCHAR2)
    RETURN VARCHAR2
    AS
        NUEVA_CAD VARCHAR2(2000);
        CARAC CHAR(1);
    BEGIN
        FOR I IN 1..LENGTH(CAD) LOOP
            CARAC:=SUBSTR(CAD,I,1);
            IF (CARAC NOT BETWEEN 'a' AND 'z') AND (CARAC NOT BETWEEN 'A' AND 'Z') THEN
                CARAC :=' ';
            END IF;
            NUEVA_CAD := NUEVA_CAD || CARAC;
        END LOOP;
        RETURN NUEVA_CAD;
    END SUST_CARACT;

SET SERVEROUTPUT ON;

    DECLARE
        CAD VARCHAR2(100):='Cadena de letras que si pongo un "," me lo manda a la mierda';
    BEGIN
        DBMS_OUTPUT.PUT_LINE(SUST_CARACT(CAD));
    END;